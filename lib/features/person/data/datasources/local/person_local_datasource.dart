import 'package:isar_community/isar.dart';
import 'package:people_randomizer/features/person/data/models/login/login_model.dart';
import 'package:people_randomizer/features/person/data/models/person/person_model.dart';

abstract class PersonLocalDatasource {
  Future<void> savePerson({required PersonModel person});

  Stream<List<PersonModel>> watchPersistentPeople({bool newestFirst = false});

  Stream<bool> watchPersonByUuid({required String uuid});

  Future<void> deletePerson({required String uuid});

  Future<void> deleteAllPeople();
}

class PersonLocalDatasourceImpl implements PersonLocalDatasource {
  final Isar isar;

  const PersonLocalDatasourceImpl({required this.isar});

  @override
  Future<void> savePerson({required PersonModel person}) async {
    await isar.writeTxn(() async {
      await isar.personModels.put(person);
    });
  }

  @override
  Stream<List<PersonModel>> watchPersistentPeople({bool newestFirst = false}) {
    return isar.personModels.where().watch(fireImmediately: true).map((people) {
      if (newestFirst) {
        final sorted = List<PersonModel>.from(people);
        sorted.sort((a, b) => b.isarId.compareTo(a.isarId));
        return sorted;
      }
      return people;
    });
  }

  @override
  Stream<bool> watchPersonByUuid({required String uuid}) {
    return isar.personModels
        .filter()
        .login((q) => q.uuidEqualTo(uuid))
        .watch(fireImmediately: true)
        .map((persons) => persons.isNotEmpty);
  }

  @override
  Future<void> deletePerson({required String uuid}) async {
    await isar.writeTxn(() async {
      final person = await isar.personModels
          .filter()
          .login((q) => q.uuidEqualTo(uuid))
          .findFirst();
      if (person != null) {
        await isar.personModels.delete(person.isarId);
      }
    });
  }

  @override
  Future<void> deleteAllPeople() async {
    await isar.writeTxn(() async {
      await isar.personModels.clear();
    });
  }
}
