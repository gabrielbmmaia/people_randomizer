import 'package:people_randomizer/core/types/app_types.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';
import 'package:people_randomizer/features/person/domain/repositories/person_repository.dart';

class GetAllPersistentPeopleUsecase {
  final PersonRepository repository;

  const GetAllPersistentPeopleUsecase({required this.repository});

  ResultFuture<List<PersonEntity>> call() async {
    return repository.getAllPersons();
  }
}
