import 'package:multiple_result/multiple_result.dart';
import 'package:people_randomizer/core/types/app_types.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';

abstract class PersonRepository {
  ResultFuture<Unit> fetchAndSaveNewPerson();

  ResultFuture<Unit> savePerson({required PersonEntity person});

  Stream<List<PersonEntity>> watchSavedPeople({bool newestFirst = false});

  Stream<bool> watchPersonExists({required String uuid});

  ResultFuture<Unit> deletePersistentPerson({required String uuid});

  ResultFuture<Unit> deleteAllPeople();
}
