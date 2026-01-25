import 'package:people_randomizer/core/helpers/network_info.dart';
import 'package:people_randomizer/core/mixins/repository_runner_mixin.dart';
import 'package:people_randomizer/core/types/app_types.dart';
import 'package:people_randomizer/features/person/data/datasources/person_remote_datasource.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';
import 'package:people_randomizer/features/person/domain/repositories/person_repository.dart';
import 'package:talker_flutter/talker_flutter.dart';

class PersonRepositoryImpl
    with RepositoryRunnerMixin
    implements PersonRepository {
  final PersonRemoteDatasource _remoteDatasource;

  @override
  final NetworkInfo networkInfo;
  @override
  final Talker talker;

  const PersonRepositoryImpl({
    required PersonRemoteDatasource remoteDatasource,
    required this.networkInfo,
    required this.talker,
  }) : _remoteDatasource = remoteDatasource;

  @override
  ResultFuture<PersonEntity> fetchNewPerson() {
    return runRemote(() async {
      final response = await _remoteDatasource.fetchRandomPerson();
      return response.results.first;
    });
  }
}
