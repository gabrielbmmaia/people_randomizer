import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';
import 'package:people_randomizer/features/person/domain/repositories/person_repository.dart';

class WatchPersistentPeopleUseCase {
  final PersonRepository repository;

  const WatchPersistentPeopleUseCase({required this.repository});

  Stream<List<PersonEntity>> call({bool newestFirst = false}) {
    return repository.watchSavedPeople(newestFirst: newestFirst);
  }
}
