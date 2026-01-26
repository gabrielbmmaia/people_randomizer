import 'package:multiple_result/multiple_result.dart';
import 'package:people_randomizer/core/helpers/network_info.dart';
import 'package:people_randomizer/core/mixins/repository_runner_mixin.dart';
import 'package:people_randomizer/core/types/app_types.dart';
import 'package:people_randomizer/features/person/data/datasources/local/person_local_datasource.dart';
import 'package:people_randomizer/features/person/data/datasources/remote/person_remote_datasource.dart';
import 'package:people_randomizer/features/person/data/models/person/person_model.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';
import 'package:people_randomizer/features/person/domain/repositories/person_repository.dart';
import 'package:talker_flutter/talker_flutter.dart';

class PersonRepositoryImpl
    with RepositoryRunnerMixin
    implements PersonRepository {
  final PersonRemoteDatasource _remoteDatasource;
  final PersonLocalDatasource _localDatasource;

  @override
  final NetworkInfo networkInfo;
  @override
  final Talker talker;

  const PersonRepositoryImpl({
    required PersonRemoteDatasource remoteDatasource,
    required PersonLocalDatasource localDatasource,
    required this.networkInfo,
    required this.talker,
  }) : _remoteDatasource = remoteDatasource,
       _localDatasource = localDatasource;

  @override
  ResultFuture<Unit> fetchAndSaveNewPerson() {
    return runRemote(() async {
      final response = await _remoteDatasource.fetchRandomPerson();
      final model = response.results.first;
      await _localDatasource.savePerson(person: model);
      return unit;
    });
  }

  @override
  ResultFuture<Unit> savePerson({required PersonEntity person}) {
    return runLocal(() async {
      final model = PersonModel.fromEntity(person);
      await _localDatasource.savePerson(person: model);
      return unit;
    });
  }

  @override
  Stream<List<PersonEntity>> watchSavedPeople({bool newestFirst = false}) {
    return _localDatasource.watchPersistentPeople(newestFirst: newestFirst);
  }

  @override
  Stream<bool> watchPersonExists({required String uuid}) {
    return _localDatasource.watchPersonByUuid(uuid: uuid);
  }

  @override
  ResultFuture<Unit> deletePersistentPerson({required String uuid}) async {
    return runLocal(() async {
      await _localDatasource.deletePerson(uuid: uuid);
      return unit;
    });
  }

  @override
  ResultFuture<Unit> deleteAllPeople() async {
    return runLocal(() async {
      await _localDatasource.deleteAllPeople();
      return unit;
    });
  }
}
