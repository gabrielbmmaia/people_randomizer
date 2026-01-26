import 'package:people_randomizer/features/person/domain/repositories/person_repository.dart';

class WatchPersonExistsUseCase {
  final PersonRepository repository;

  const WatchPersonExistsUseCase({required this.repository});

  Stream<bool> call({required String uuid}) {
    return repository.watchPersonExists(uuid: uuid);
  }
}
