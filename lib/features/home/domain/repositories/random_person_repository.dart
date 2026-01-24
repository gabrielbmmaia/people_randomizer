import 'package:people_randomizer/core/types/app_types.dart';
import 'package:people_randomizer/features/home/domain/entities/person_entity.dart';

abstract class RandomPersonRepository {
  ResultFuture<PersonEntity> fetchNewPerson();
}
