import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/person_entity.dart';
import '../../domain/usecases/fetch_new_person_usecase.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final FetchNewPersonUseCase _fetchNewPersonUseCase;

  Ticker? _ticker;
  Duration _elapsedTime = Duration.zero;
  Duration _lastActionTime = Duration.zero;
  bool _isBusy = false;

  final List<PersonEntity> _currentList = [];

  HomeCubit({required FetchNewPersonUseCase fetchNewPersonUseCase})
    : _fetchNewPersonUseCase = fetchNewPersonUseCase,
      super(HomeInitial());

  void startTicker(TickerProvider vsync) {
    _ticker = vsync.createTicker(_onTick);
    _ticker?.start();
    _fetchNewPerson();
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
      emit(HomeLoading());
    }

    final result = await _fetchNewPersonUseCase();

    result.when(
      (success) {
        _currentList.add(success);
        emit(HomeSuccess(people: List.from(_currentList)));
      },
      (failure) {
        if (_currentList.isEmpty) {
          emit(HomeError(failure.message));
        }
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
