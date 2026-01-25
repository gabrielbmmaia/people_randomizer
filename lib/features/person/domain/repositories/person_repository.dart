import 'package:people_randomizer/core/types/app_types.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';

abstract class PersonRepository {
  ResultFuture<PersonEntity> fetchAndSaveNewPerson();

  ResultFuture<List<PersonEntity>> getAllPersons();
}
