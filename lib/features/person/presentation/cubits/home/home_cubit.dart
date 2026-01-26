import 'dart:async';

import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:people_randomizer/features/person/domain/usecases/watch_persistent_people_usecase.dart';
import 'package:people_randomizer/features/person/presentation/cubits/home/home_state.dart';

import '../../../domain/entities/person_entity.dart';
import '../../../domain/usecases/fetch_and_save_new_person_usecase.dart';

class HomeCubit extends Cubit<HomeState> {
  final FetchAndSaveNewPersonUseCase _fetchNewPersonUseCase;
  final WatchPersistentPeopleUseCase _watchPersistentPeopleUseCase;

  StreamSubscription<List<PersonEntity>>? _subscription;

  HomeCubit({
    required FetchAndSaveNewPersonUseCase fetchAndSaveNewPersonUseCase,
    required WatchPersistentPeopleUseCase watchPersistentPeopleUseCase,
  }) : _fetchNewPersonUseCase = fetchAndSaveNewPersonUseCase,
       _watchPersistentPeopleUseCase = watchPersistentPeopleUseCase,
       super(HomeInitial()) {
    _initStream();
  }

  Ticker? _ticker;
  Duration _elapsedTime = Duration.zero;
  Duration _lastActionTime = Duration.zero;
  bool _isBusy = false;

  void _initStream() {
    _subscription?.cancel();
    _subscription = _watchPersistentPeopleUseCase(newestFirst: true).listen((
      peopleList,
    ) {
      emit(HomeSuccess(people: peopleList));
    }, onError: (error) => emit(HomeError(error.toString(), people: [])));
  }

  void startTicker(TickerProvider vsync) {
    _ticker = vsync.createTicker(_onTick);
    _ticker?.start();
    _fetchNewPerson();
  }

  void pauseTicker() {
    if (_ticker?.isActive ?? false) {
      _ticker?.stop();
    }
    reset();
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

    final result = await _fetchNewPersonUseCase();

    result.whenError((failure) => emit(HomeError(failure.message)));

    _isBusy = false;
  }

  void reset() {
    _isBusy = false;
    _elapsedTime = Duration.zero;
    _lastActionTime = Duration.zero;
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    _ticker?.dispose();
    return super.close();
  }
}
