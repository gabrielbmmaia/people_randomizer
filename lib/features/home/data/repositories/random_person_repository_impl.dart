import 'package:people_randomizer/core/helpers/network_info.dart';
import 'package:people_randomizer/core/mixins/repository_runner_mixin.dart';
import 'package:people_randomizer/core/types/app_types.dart';
import 'package:people_randomizer/features/home/data/datasources/random_person_remote_datasource.dart';
import 'package:people_randomizer/features/home/domain/entities/person_entity.dart';
import 'package:people_randomizer/features/home/domain/repositories/random_person_repository.dart';
import 'package:talker_flutter/talker_flutter.dart';

class RandomPersonRepositoryImpl
    with RepositoryRunnerMixin
    implements RandomPersonRepository {
  final RandomPersonRemoteDatasource _remoteDatasource;

  @override
  final NetworkInfo networkInfo;
  @override
  final Talker talker;

  const RandomPersonRepositoryImpl({
    required RandomPersonRemoteDatasource remoteDatasource,
    required this.networkInfo,
    required this.talker,
  }) : _remoteDatasource = remoteDatasource;

  @override
  ResultFuture<PersonEntity> fetchNewPerson() {
    return runRemote(() async {
      final response = await _remoteDatasource.getRandomPerson();
      return response.results.first;
    });
  }
}
