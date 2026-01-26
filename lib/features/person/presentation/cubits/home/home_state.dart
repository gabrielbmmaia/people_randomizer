import 'package:equatable/equatable.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {
  final List<PersonEntity> people;

  const HomeLoading({this.people = const []});

  @override
  List<Object> get props => [people];
}

class HomeSuccess extends HomeState {
  final List<PersonEntity> people;

  const HomeSuccess({this.people = const []});

  @override
  List<Object> get props => [people];
}

class HomeError extends HomeState {
  final String message;
  final List<PersonEntity> people;

  const HomeError(this.message, {this.people = const []});

  @override
  List<Object> get props => [message, people];
}
