import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:people_randomizer/features/person/domain/usecases/delete_all_people_usecase.dart';
import 'package:people_randomizer/features/person/domain/usecases/delete_persistent_person_usecase.dart';
import 'package:people_randomizer/features/person/domain/usecases/watch_persistent_people_usecase.dart';
import 'package:people_randomizer/features/person/presentation/cubits/persistent/persistent_state.dart';

class PersistentCubit extends Cubit<PersistentState> {
  final WatchPersistentPeopleUseCase _watchUseCase;
  final DeletePersistentPersonUseCase _deleteUseCase;
  final DeleteAllPeopleUseCase _deleteAllUseCase;

  StreamSubscription? _subscription;

  PersistentCubit({
    required WatchPersistentPeopleUseCase watchUseCase,
    required DeletePersistentPersonUseCase deleteUseCase,
    required DeleteAllPeopleUseCase deleteAllUseCase,
  }) : _watchUseCase = watchUseCase,
       _deleteUseCase = deleteUseCase,
       _deleteAllUseCase = deleteAllUseCase,
       super(PersistentLoading()) {
    _initStream();
  }

  void _initStream() {
    _subscription?.cancel();
    _subscription = _watchUseCase().listen(
      (peopleList) {
        peopleList.isEmpty
            ? emit(PersistentEmpty())
            : emit(PersistentSuccess(people: peopleList));
      },
      onError: (error) {
        emit(PersistentError(error.toString()));
      },
    );
  }

  Future<void> deletePerson({required String uuid}) async {
    final currentState = state;
    if (currentState is PersistentSuccess) {
      emit(
        currentState.copyWith(
          deletingIds: {...currentState.deletingIds, uuid},
          successMessage: () => null,
          errorMessage: () => null,
        ),
      );

      final result = await _deleteUseCase(uuid: uuid);

      result.when(
        (success) {
          emit(
            currentState.copyWith(
              deletingIds: {...currentState.deletingIds}..remove(uuid),
              successMessage: () => "Pessoa deletada com sucesso",
            ),
          );
        },
        (error) {
          emit(
            currentState.copyWith(
              deletingIds: {...currentState.deletingIds}..remove(uuid),
              errorMessage: () => error.message,
            ),
          );
        },
      );
    }
  }

  Future<void> deleteAllPeople() async {
    final currentState = state;
    if (currentState is PersistentSuccess) {
      emit(PersistentLoading());

      final result = await _deleteAllUseCase();

      result.when(
        (success) {
          emit(PersistentEmpty());
        },
        (error) {
          emit(currentState.copyWith(errorMessage: () => error.message));
        },
      );
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
