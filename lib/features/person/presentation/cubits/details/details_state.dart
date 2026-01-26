import 'package:equatable/equatable.dart';

sealed class DetailsState extends Equatable {
  const DetailsState();

  @override
  List<Object?> get props => [];
}

class DetailsLoading extends DetailsState {}

class DetailsLoaded extends DetailsState {
  final bool isSaved;
  final String? message;
  final String? errorMessage;

  const DetailsLoaded({required this.isSaved, this.message, this.errorMessage});

  DetailsLoaded copyWith({
    bool? isSaved,
    String? Function()? message,
    String? Function()? errorMessage,
  }) {
    return DetailsLoaded(
      isSaved: isSaved ?? this.isSaved,
      message: message != null ? message() : this.message,
      errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [isSaved, message, errorMessage];
}

class DetailsError extends DetailsState {
  final String message;

  const DetailsError({required this.message});
}
