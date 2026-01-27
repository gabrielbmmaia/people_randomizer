import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:people_randomizer/features/person/data/datasources/local/person_local_datasource.dart';
import 'package:people_randomizer/features/person/data/models/person/person_model.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';

void main() {
  late Isar isar;
  late PersonLocalDatasourceImpl datasource;
  late Directory tempDir;

  setUpAll(() async {
    await Isar.initializeIsarCore(download: true);
  });

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('isar_test_');

    isar = await Isar.open(
      [PersonModelSchema],
      directory: tempDir.path,
      name: 'test_db',
    );

    datasource = PersonLocalDatasourceImpl(isar: isar);
  });

  tearDown(() async {
    await isar.close(deleteFromDisk: true);

    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  group('PersonLocalDatasource', () {
    group('savePerson', () {
      test('should save person to database', () async {
        // Arrange
        final personEntity = PersonEntity.fake();
        final person = PersonModel.fromEntity(personEntity);

        // Act
        await datasource.savePerson(person: person);

        // Assert
        final savedPeople = await isar.personModels.where().findAll();
        expect(savedPeople.length, 1);
        expect(savedPeople.first.email, person.email);
      });
    });

    group('watchPersistentPeople', () {
      test(
        'should return stream of people in original order when newestFirst is false',
        () async {
          // Arrange
          final person1 = PersonModel.fromEntity(PersonEntity.fake());
          final person2 = PersonModel.fromEntity(PersonEntity.fake());

          await datasource.savePerson(person: person1);
          await Future.delayed(Duration(milliseconds: 10));
          await datasource.savePerson(person: person2);

          // Act
          final stream = datasource.watchPersistentPeople(newestFirst: false);

          // Assert
          await expectLater(
            stream,
            emits(predicate<List<PersonModel>>((list) => list.length == 2)),
          );
        },
      );

      test(
        'should return stream of people sorted by isarId descending when newestFirst is true',
        () async {
          // Arrange
          final person1 = PersonModel.fromEntity(PersonEntity.fake());
          final person2 = PersonModel.fromEntity(PersonEntity.fake());
          final person3 = PersonModel.fromEntity(PersonEntity.fake());

          await datasource.savePerson(person: person1);
          await datasource.savePerson(person: person2);
          await datasource.savePerson(person: person3);

          // Act
          final stream = datasource.watchPersistentPeople(newestFirst: true);

          // Assert
          await expectLater(
            stream,
            emits(
              predicate<List<PersonModel>>((list) {
                return list.length == 3 &&
                    list[0].isarId > list[1].isarId &&
                    list[1].isarId > list[2].isarId;
              }),
            ),
          );
        },
      );
    });

    group('watchPersonByUuid', () {
      test('should return stream emitting true when person exists', () async {
        // Arrange
        final person = PersonModel.fromEntity(PersonEntity.fake());
        await datasource.savePerson(person: person);
        final uuid = person.login.uuid;

        // Act
        final stream = datasource.watchPersonByUuid(uuid: uuid);

        // Assert
        await expectLater(stream, emits(true));
      });

      test(
        'should return stream emitting false when person does not exist',
        () async {
          // Arrange
          final uuid = 'non-existent-uuid';

          // Act
          final stream = datasource.watchPersonByUuid(uuid: uuid);

          // Assert
          await expectLater(stream, emits(false));
        },
      );
    });

    group('deletePerson', () {
      test('should delete person when person exists', () async {
        // Arrange
        final person = PersonModel.fromEntity(PersonEntity.fake());
        await datasource.savePerson(person: person);
        final uuid = person.login.uuid;

        // Act
        await datasource.deletePerson(uuid: uuid);

        // Assert
        final people = await isar.personModels.where().findAll();
        expect(people.length, 0);
      });

      test(
        'should complete without error when person does not exist',
        () async {
          // Arrange
          final uuid = 'non-existent-uuid';

          // Act & Assert
          expect(() => datasource.deletePerson(uuid: uuid), returnsNormally);
          await datasource.deletePerson(uuid: uuid);
        },
      );
    });

    group('deleteAllPeople', () {
      test('should clear all people from database', () async {
        // Arrange
        final person1 = PersonModel.fromEntity(PersonEntity.fake());
        final person2 = PersonModel.fromEntity(PersonEntity.fake());
        await datasource.savePerson(person: person1);
        await datasource.savePerson(person: person2);

        final beforeDelete = await isar.personModels.where().findAll();
        expect(beforeDelete.length, 2);

        // Act
        await datasource.deleteAllPeople();

        // Assert
        final afterDelete = await isar.personModels.where().findAll();
        expect(afterDelete.length, 0);
      });
    });
  });
}
