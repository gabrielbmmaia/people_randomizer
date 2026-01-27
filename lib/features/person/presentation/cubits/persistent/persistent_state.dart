import 'package:equatable/equatable.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';

sealed class PersistentState extends Equatable {
  const PersistentState();

  @override
  List<Object?> get props => [];
}

class PersistentEmpty extends PersistentState {}

class PersistentLoading extends PersistentState {}

class PersistentSuccess extends PersistentState {
  final List<PersonEntity> people;
  final Set<String> deletingIds;
  final String? successMessage;
  final String? errorMessage;

  const PersistentSuccess({
    required this.people,
    this.deletingIds = const {},
    this.successMessage,
    this.errorMessage,
  });

  PersistentSuccess copyWith({
    List<PersonEntity>? people,
    Set<String>? deletingIds,
    String? Function()? successMessage,
    String? Function()? errorMessage,
  }) {
    return PersistentSuccess(
      people: people ?? this.people,
      deletingIds: deletingIds ?? this.deletingIds,
      successMessage: successMessage != null
          ? successMessage()
          : this.successMessage,
      errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    people,
    deletingIds.toList(),
    successMessage,
    errorMessage,
  ];
}

class PersistentError extends PersistentState {
  final String message;

  const PersistentError(this.message);
}
