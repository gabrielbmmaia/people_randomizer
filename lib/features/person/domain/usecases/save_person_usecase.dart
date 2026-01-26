import 'package:multiple_result/multiple_result.dart';
import 'package:people_randomizer/core/types/app_types.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';
import 'package:people_randomizer/features/person/domain/repositories/person_repository.dart';

class SavePersonUseCase {
  final PersonRepository repository;

  const SavePersonUseCase({required this.repository});

  ResultFuture<Unit> call({required PersonEntity person}) async {
    return repository.savePerson(person: person);
  }
}
