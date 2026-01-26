import 'package:multiple_result/multiple_result.dart';
import 'package:people_randomizer/core/types/app_types.dart';
import 'package:people_randomizer/features/person/domain/repositories/person_repository.dart';

class DeleteAllPeopleUseCase {
  final PersonRepository repository;

  const DeleteAllPeopleUseCase({required this.repository});

  ResultFuture<Unit> call() async {
    return repository.deleteAllPeople();
  }
}
