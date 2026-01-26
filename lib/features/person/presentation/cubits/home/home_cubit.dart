import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:people_randomizer/features/person/presentation/cubits/home/home_state.dart';

import '../../../domain/entities/person_entity.dart';
import '../../../domain/usecases/fetch_and_save_new_person_usecase.dart';

class HomeCubit extends Cubit<HomeState> {
  final FetchAndSaveNewPersonUseCase _fetchNewPersonUseCase;

  HomeCubit({
    required FetchAndSaveNewPersonUseCase fetchAndSaveNewPersonUseCase,
  }) : _fetchNewPersonUseCase = fetchAndSaveNewPersonUseCase,
       super(HomeInitial());

  Ticker? _ticker;
  Duration _elapsedTime = Duration.zero;
  Duration _lastActionTime = Duration.zero;
  bool _isBusy = false;

  final List<PersonEntity> _currentList = [];

  void startTicker(TickerProvider vsync) {
    _ticker = vsync.createTicker(_onTick);
    _ticker?.start();
    _fetchNewPerson();
  }

  void pauseTicker() {
    if (_ticker?.isActive ?? false) {
      _ticker?.stop();
      _isBusy = false;
    }
  }

  void resumeTicker() {
    if (!(_ticker?.isActive ?? false)) {
      _ticker?.start();
    }
  }

  void _onTick(Duration elapsed) {
    _elapsedTime = elapsed;
    if (_elapsedTime - _lastActionTime >= const Duration(seconds: 5)) {
      if (!_isBusy) {
        _lastActionTime = _elapsedTime;
        _fetchNewPerson();
      }
    }
  }

  Future<void> _fetchNewPerson() async {
    _isBusy = true;

    if (state is HomeInitial) {
      emit(HomeLoading(people: List.from(_currentList)));
    }

    final result = await _fetchNewPersonUseCase();

    result.when(
      (success) {
        _currentList.add(success);
        emit(HomeSuccess(people: List.from(_currentList)));
      },
      (failure) {
        emit(HomeError(failure.message, people: List.from(_currentList)));
      },
    );

    _isBusy = false;
  }

  @override
  Future<void> close() {
    _ticker?.dispose();
    return super.close();
  }
}
