import 'package:multiple_result/multiple_result.dart';
import 'package:people_randomizer/core/types/app_types.dart';
import 'package:people_randomizer/features/person/domain/repositories/person_repository.dart';

class DeletePersistentPersonUseCase {
  final PersonRepository repository;

  const DeletePersistentPersonUseCase({required this.repository});

  ResultFuture<Unit> call({required String uuid}) async {
    return repository.deletePersistentPerson(uuid: uuid);
  }
}
