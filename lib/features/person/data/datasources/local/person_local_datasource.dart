import 'package:isar_community/isar.dart';
import 'package:people_randomizer/features/person/data/models/login/login_model.dart';
import 'package:people_randomizer/features/person/data/models/person/person_model.dart';

abstract class PersonLocalDatasource {
  Future<void> savePerson({required PersonModel person});

  Future<List<PersonModel>> getAllPersons();

  Future<void> deletePerson({required String uuid});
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
  Future<List<PersonModel>> getAllPersons() async {
    return await isar.personModels.where().findAll();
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
}
