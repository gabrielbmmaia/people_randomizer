import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:mocktail/mocktail.dart';
import 'package:people_randomizer/core/errors/failures.dart';
import 'package:people_randomizer/core/helpers/network_info.dart';
import 'package:people_randomizer/features/person/data/datasources/local/person_local_datasource.dart';
import 'package:people_randomizer/features/person/data/datasources/remote/person_remote_datasource.dart';
import 'package:people_randomizer/features/person/data/models/person/person_model.dart';
import 'package:people_randomizer/features/person/data/models/person_response/person_response.dart';
import 'package:people_randomizer/features/person/data/repositories/person_repository_impl.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';
import 'package:talker_flutter/talker_flutter.dart';

class MockPersonRemoteDatasource extends Mock
    implements PersonRemoteDatasource {}

class MockPersonLocalDatasource extends Mock implements PersonLocalDatasource {}

class MockNetworkInfo extends Mock implements NetworkInfo {}

class MockTalker extends Mock implements Talker {}

void main() {
  late PersonRepositoryImpl repository;
  late MockPersonRemoteDatasource mockRemoteDatasource;
  late MockPersonLocalDatasource mockLocalDatasource;
  late MockNetworkInfo mockNetworkInfo;
  late MockTalker mockTalker;

  setUpAll(() {
    registerFallbackValue(PersonModel.fromEntity(PersonEntity.fake()));
    registerFallbackValue(PersonEntity.fake());
  });

  setUp(() {
    mockRemoteDatasource = MockPersonRemoteDatasource();
    mockLocalDatasource = MockPersonLocalDatasource();
    mockNetworkInfo = MockNetworkInfo();
    mockTalker = MockTalker();

    repository = PersonRepositoryImpl(
      remoteDatasource: mockRemoteDatasource,
      localDatasource: mockLocalDatasource,
      networkInfo: mockNetworkInfo,
      talker: mockTalker,
    );

    when(() => mockTalker.handle(any(), any(), any())).thenReturn(null);
  });

  group('PersonRepositoryImpl', () {
    group('fetchAndSaveNewPerson', () {
      test(
        'should return Success when fetch and save are successful',
        () async {
          // Arrange
          final personModel = PersonModel.fromEntity(PersonEntity.fake());
          final response = PersonResponse(results: [personModel]);

          when(() => mockNetworkInfo.isConnected).thenAnswer((_) async => true);
          when(
            () => mockRemoteDatasource.fetchRandomPerson(),
          ).thenAnswer((_) async => response);
          when(
            () => mockLocalDatasource.savePerson(person: any(named: 'person')),
          ).thenAnswer((_) async {});

          // Act
          final result = await repository.fetchAndSaveNewPerson();

          // Assert
          expect(result.isSuccess(), true);
          verify(() => mockNetworkInfo.isConnected).called(1);
          verify(() => mockRemoteDatasource.fetchRandomPerson()).called(1);
          verify(
            () => mockLocalDatasource.savePerson(person: personModel),
          ).called(1);
        },
      );

      test('should return ConnectionFailure when no network', () async {
        // Arrange
        when(() => mockNetworkInfo.isConnected).thenAnswer((_) async => false);

        // Act
        final result = await repository.fetchAndSaveNewPerson();

        // Assert
        expect(result.isError(), true);
        expect(result.tryGetError(), isA<ConnectionFailure>());
        verify(() => mockNetworkInfo.isConnected).called(1);
        verifyNever(() => mockRemoteDatasource.fetchRandomPerson());
      });

      test(
        'should return ServerFailure when API throws DioException',
        () async {
          // Arrange
          when(() => mockNetworkInfo.isConnected).thenAnswer((_) async => true);
          when(() => mockRemoteDatasource.fetchRandomPerson()).thenThrow(
            DioException(
              requestOptions: RequestOptions(path: '/'),
              response: Response(
                statusCode: 500,
                requestOptions: RequestOptions(path: '/'),
              ),
              type: DioExceptionType.badResponse,
            ),
          );

          // Act
          final result = await repository.fetchAndSaveNewPerson();

          // Assert
          expect(result.isError(), true);
          expect(result.tryGetError(), isA<ServerFailure>());
          verify(() => mockRemoteDatasource.fetchRandomPerson()).called(1);
        },
      );

      test(
        'should return CacheFailure when database throws IsarError',
        () async {
          // Arrange
          final personModel = PersonModel.fromEntity(PersonEntity.fake());
          final response = PersonResponse(results: [personModel]);

          when(() => mockNetworkInfo.isConnected).thenAnswer((_) async => true);
          when(
            () => mockRemoteDatasource.fetchRandomPerson(),
          ).thenAnswer((_) async => response);
          when(
            () => mockLocalDatasource.savePerson(person: any(named: 'person')),
          ).thenThrow(IsarError('Database error'));

          // Act
          final result = await repository.fetchAndSaveNewPerson();

          // Assert
          expect(result.isError(), true);
          expect(result.tryGetError(), isA<CacheFailure>());
          verify(
            () => mockLocalDatasource.savePerson(person: personModel),
          ).called(1);
        },
      );
    });

    group('savePerson', () {
      test('should return Success when person is saved successfully', () async {
        // Arrange
        final person = PersonEntity.fake();

        when(
          () => mockLocalDatasource.savePerson(person: any(named: 'person')),
        ).thenAnswer((_) async {});

        // Act
        final result = await repository.savePerson(person: person);

        // Assert
        expect(result.isSuccess(), true);
        verify(
          () => mockLocalDatasource.savePerson(
            person: any(named: 'person', that: isA<PersonModel>()),
          ),
        ).called(1);
      });

      test('should return CacheFailure when database throws error', () async {
        // Arrange
        final person = PersonEntity.fake();

        when(
          () => mockLocalDatasource.savePerson(person: any(named: 'person')),
        ).thenThrow(IsarError('Database error'));

        // Act
        final result = await repository.savePerson(person: person);

        // Assert
        expect(result.isError(), true);
        expect(result.tryGetError(), isA<CacheFailure>());
      });
    });

    group('watchSavedPeople', () {
      test(
        'should return stream from local datasource with newestFirst=false',
        () {
          // Arrange
          final people = [PersonModel.fromEntity(PersonEntity.fake())];
          when(
            () => mockLocalDatasource.watchPersistentPeople(newestFirst: false),
          ).thenAnswer((_) => Stream.value(people));

          // Act
          final stream = repository.watchSavedPeople(newestFirst: false);

          // Assert
          expect(stream, emits(people));
          verify(
            () => mockLocalDatasource.watchPersistentPeople(newestFirst: false),
          ).called(1);
        },
      );

      test(
        'should return stream from local datasource with newestFirst=true',
        () {
          // Arrange
          final people = [PersonModel.fromEntity(PersonEntity.fake())];
          when(
            () => mockLocalDatasource.watchPersistentPeople(newestFirst: true),
          ).thenAnswer((_) => Stream.value(people));

          // Act
          final stream = repository.watchSavedPeople(newestFirst: true);

          // Assert
          expect(stream, emits(people));
          verify(
            () => mockLocalDatasource.watchPersistentPeople(newestFirst: true),
          ).called(1);
        },
      );
    });

    group('watchPersonExists', () {
      test('should return stream from local datasource', () {
        // Arrange
        const uuid = 'test-uuid-123';
        when(
          () => mockLocalDatasource.watchPersonByUuid(uuid: uuid),
        ).thenAnswer((_) => Stream.value(true));

        // Act
        final stream = repository.watchPersonExists(uuid: uuid);

        // Assert
        expect(stream, emits(true));
        verify(
          () => mockLocalDatasource.watchPersonByUuid(uuid: uuid),
        ).called(1);
      });
    });

    group('deletePersistentPerson', () {
      test(
        'should return Success when person is deleted successfully',
        () async {
          // Arrange
          const uuid = 'test-uuid-123';
          when(
            () => mockLocalDatasource.deletePerson(uuid: uuid),
          ).thenAnswer((_) async {});

          // Act
          final result = await repository.deletePersistentPerson(uuid: uuid);

          // Assert
          expect(result.isSuccess(), true);
          verify(() => mockLocalDatasource.deletePerson(uuid: uuid)).called(1);
        },
      );

      test('should return CacheFailure when database throws error', () async {
        // Arrange
        const uuid = 'test-uuid-123';
        when(
          () => mockLocalDatasource.deletePerson(uuid: uuid),
        ).thenThrow(IsarError('Database error'));

        // Act
        final result = await repository.deletePersistentPerson(uuid: uuid);

        // Assert
        expect(result.isError(), true);
        expect(result.tryGetError(), isA<CacheFailure>());
      });
    });

    group('deleteAllPeople', () {
      test(
        'should return Success when all people are deleted successfully',
        () async {
          // Arrange
          when(
            () => mockLocalDatasource.deleteAllPeople(),
          ).thenAnswer((_) async {});

          // Act
          final result = await repository.deleteAllPeople();

          // Assert
          expect(result.isSuccess(), true);
          verify(() => mockLocalDatasource.deleteAllPeople()).called(1);
        },
      );

      test('should return CacheFailure when database throws error', () async {
        // Arrange
        when(
          () => mockLocalDatasource.deleteAllPeople(),
        ).thenThrow(IsarError('Database error'));

        // Act
        final result = await repository.deleteAllPeople();

        // Assert
        expect(result.isError(), true);
        expect(result.tryGetError(), isA<CacheFailure>());
      });
    });
  });
}
