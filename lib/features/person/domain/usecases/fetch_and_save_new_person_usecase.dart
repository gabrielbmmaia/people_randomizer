import 'package:multiple_result/multiple_result.dart';
import 'package:people_randomizer/core/types/app_types.dart';
import 'package:people_randomizer/features/person/domain/repositories/person_repository.dart';

class FetchAndSaveNewPersonUseCase {
  final PersonRepository repository;

  const FetchAndSaveNewPersonUseCase({required this.repository});

  ResultFuture<Unit> call() async {
    return repository.fetchAndSaveNewPerson();
  }
}
