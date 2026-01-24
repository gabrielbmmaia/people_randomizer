import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

class ConnectionFailure extends Failure {
  const ConnectionFailure([String? message])
    : super(message ?? 'Sem conexão com a internet. Verifique sua rede.');
}

class ServerFailure extends Failure {
  const ServerFailure([String? message])
    : super(
        message ?? 'Ocorreu um erro no servidor. Tente novamente mais tarde',
      );
}

class CacheFailure extends Failure {
  const CacheFailure([String? message])
    : super(message ?? 'Erro ao acessar os dados salvos no dispositivo.');
}

class InvalidDataFailure extends Failure {
  const InvalidDataFailure(String message)
    : super('Dados inconsistentes: $message');
}

class UnknownFailure extends Failure {
  const UnknownFailure([String? message])
    : super(message ?? 'Ocorreu um erro desconhecido.');
}
