import 'package:dio/dio.dart';
import 'package:isar_community/isar.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:people_randomizer/core/helpers/network_info.dart';
import 'package:talker_flutter/talker_flutter.dart';

import '../errors/exceptions.dart';
import '../errors/failures.dart';
import '../types/app_types.dart';

mixin RepositoryRunnerMixin {
  NetworkInfo get networkInfo;
  Talker get talker;

  ResultFuture<T> runRemote<T>(Future<T> Function() action) async {
    if (!await networkInfo.isConnected) {
      return Error(ConnectionFailure());
    }
    return _runBlock(action);
  }

  ResultFuture<T> runLocal<T>(Future<T> Function() action) async {
    return _runBlock(action);
  }

  ResultFuture<T> _runBlock<T>(Future<T> Function() action) async {
    try {
      final result = await action();
      return Success(result);
    } on DioException catch (e, s) {
      talker.handle(e, s, 'Erro de API');
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        return Error(ServerFailure());
      }

      if (e.response != null) {
        final apiMessage = _extractErrorMessage(e.response?.data);
        return Error(ServerFailure(apiMessage));
      }

      return Error(ServerFailure());
    } on IsarError catch (e, s) {
      talker.handle(e, s, 'Erro de Banco de Dados');
      return Error(CacheFailure());
    } on DataParsingException catch (e, s) {
      talker.handle(e, s, 'Dados inválidos');
      return Error(InvalidDataFailure(e.message ?? 'Campo desconhecido'));
    } on TypeError catch (e, s) {
      talker.handle(e, s, 'Erro de Tipagem (Bug)');
      return Error(InvalidDataFailure('Erro interno de conversão de dados.'));
    } catch (e, s) {
      talker.handle(e, s, 'Erro Desconhecido');
      return Error(UnknownFailure());
    }
  }

  String? _extractErrorMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      if (data.containsKey('message')) {
        return data['message'].toString();
      }
      if (data.containsKey('error')) {
        return data['error'].toString();
      }
      if (data.containsKey('errors') && data['errors'] is List) {
        return (data['errors'] as List).first.toString();
      }
    }

    if (data is String && data.isNotEmpty) {
      if (!data.contains('<html')) {
        return data;
      }
    }

    return null;
  }
}
