import 'package:people_randomizer/core/types/app_types.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';
import 'package:people_randomizer/features/person/domain/repositories/person_repository.dart';

class FetchNewPersonUseCase {
  final PersonRepository repository;

  const FetchNewPersonUseCase({required this.repository});

  ResultFuture<PersonEntity> call() async {
    return repository.fetchNewPerson();
  }
}
