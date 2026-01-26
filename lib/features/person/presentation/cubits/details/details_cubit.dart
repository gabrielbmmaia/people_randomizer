import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';
import 'package:people_randomizer/features/person/domain/usecases/delete_persistent_person_usecase.dart';
import 'package:people_randomizer/features/person/domain/usecases/save_person_usecase.dart';
import 'package:people_randomizer/features/person/domain/usecases/watch_person_exists_usecase.dart';
import 'package:people_randomizer/features/person/presentation/cubits/details/details_state.dart';

class DetailsCubit extends Cubit<DetailsState> {
  final DeletePersistentPersonUseCase _deleteUseCase;
  final WatchPersonExistsUseCase _watchPersonExistsUseCase;
  final SavePersonUseCase _savePersonUseCase;

  StreamSubscription<bool>? _subscription;

  DetailsCubit({
    required DeletePersistentPersonUseCase deleteUseCase,
    required WatchPersonExistsUseCase watchPersonExistsUseCase,
    required SavePersonUseCase savePersonUseCase,
  }) : _deleteUseCase = deleteUseCase,
       _watchPersonExistsUseCase = watchPersonExistsUseCase,
       _savePersonUseCase = savePersonUseCase,
       super(DetailsLoading());

  void watchPersonExists({required String uuid}) {
    _subscription?.cancel();
    _subscription = _watchPersonExistsUseCase(uuid: uuid).listen(
      (exists) {
        emit(DetailsLoaded(isSaved: exists));
      },
      onError: (error) {
        emit(DetailsError(message: error.toString()));
      },
    );
  }

  Future<void> togglePerson({required PersonEntity person}) async {
    if (state is! DetailsLoaded) return;

    final currentState = state as DetailsLoaded;

    final (action, successMessage) = currentState.isSaved
        ? (
            () => _deleteUseCase(uuid: person.login.uuid),
            "Pessoa removida com sucesso!",
          )
        : (
            () => _savePersonUseCase(person: person),
            "Pessoa salva com sucesso!",
          );
    final result = await action();
    result.when(
      (success) => emit(currentState.copyWith(message: () => successMessage)),
      (error) => emit(currentState.copyWith(errorMessage: () => error.message)),
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
