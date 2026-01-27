import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:people_randomizer/core/errors/failures.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';
import 'package:people_randomizer/features/person/domain/usecases/delete_all_people_usecase.dart';
import 'package:people_randomizer/features/person/domain/usecases/delete_persistent_person_usecase.dart';
import 'package:people_randomizer/features/person/domain/usecases/watch_persistent_people_usecase.dart';
import 'package:people_randomizer/features/person/presentation/cubits/persistent/persistent_cubit.dart';
import 'package:people_randomizer/features/person/presentation/cubits/persistent/persistent_state.dart';

class MockWatchPersistentPeopleUseCase extends Mock
    implements WatchPersistentPeopleUseCase {}

class MockDeletePersistentPersonUseCase extends Mock
    implements DeletePersistentPersonUseCase {}

class MockDeleteAllPeopleUseCase extends Mock
    implements DeleteAllPeopleUseCase {}

void main() {
  late PersistentCubit cubit;
  late MockWatchPersistentPeopleUseCase mockWatchUseCase;
  late MockDeletePersistentPersonUseCase mockDeleteUseCase;
  late MockDeleteAllPeopleUseCase mockDeleteAllUseCase;

  setUp(() {
    mockWatchUseCase = MockWatchPersistentPeopleUseCase();
    mockDeleteUseCase = MockDeletePersistentPersonUseCase();
    mockDeleteAllUseCase = MockDeleteAllPeopleUseCase();
  });

  tearDown(() {
    cubit.close();
  });

  group('PersistentCubit', () {
    test('initial state is PersistentLoading', () {
      when(() => mockWatchUseCase()).thenAnswer((_) => Stream.value([]));

      cubit = PersistentCubit(
        watchUseCase: mockWatchUseCase,
        deleteUseCase: mockDeleteUseCase,
        deleteAllUseCase: mockDeleteAllUseCase,
      );

      expect(cubit.state, isA<PersistentLoading>());
    });

    group('stream initialization', () {
      test(
        'emits PersistentSuccess when stream emits non-empty list',
        () async {
          // Arrange
          final people = [PersonEntity.fake()];
          when(
            () => mockWatchUseCase(),
          ).thenAnswer((_) => Stream.value(people));

          // Act
          cubit = PersistentCubit(
            watchUseCase: mockWatchUseCase,
            deleteUseCase: mockDeleteUseCase,
            deleteAllUseCase: mockDeleteAllUseCase,
          );

          // Assert
          await expectLater(
            cubit.stream,
            emits(
              isA<PersistentSuccess>().having(
                (s) => s.people,
                'people',
                people,
              ),
            ),
          );
        },
      );

      test('emits PersistentEmpty when stream emits empty list', () async {
        // Arrange
        when(() => mockWatchUseCase()).thenAnswer((_) => Stream.value([]));

        // Act
        cubit = PersistentCubit(
          watchUseCase: mockWatchUseCase,
          deleteUseCase: mockDeleteUseCase,
          deleteAllUseCase: mockDeleteAllUseCase,
        );

        // Assert
        await expectLater(cubit.stream, emits(isA<PersistentEmpty>()));
      });

      test('emits PersistentError when stream emits error', () async {
        // Arrange
        when(
          () => mockWatchUseCase(),
        ).thenAnswer((_) => Stream.error('Database Error'));

        // Act
        cubit = PersistentCubit(
          watchUseCase: mockWatchUseCase,
          deleteUseCase: mockDeleteUseCase,
          deleteAllUseCase: mockDeleteAllUseCase,
        );

        // Assert
        await expectLater(
          cubit.stream,
          emits(
            isA<PersistentError>().having(
              (s) => s.message,
              'message',
              'Database Error',
            ),
          ),
        );
      });
    });

    group('deletePerson', () {
      final person = PersonEntity.fake();
      final uuid = person.login.uuid;

      test('does nothing when state is not PersistentSuccess', () async {
        // Arrange (Initial state Empty)
        when(() => mockWatchUseCase()).thenAnswer((_) => Stream.value([]));
        cubit = PersistentCubit(
          watchUseCase: mockWatchUseCase,
          deleteUseCase: mockDeleteUseCase,
          deleteAllUseCase: mockDeleteAllUseCase,
        );
        await cubit.stream.first;

        // Act
        await cubit.deletePerson(uuid: uuid);

        // Assert
        verifyNever(() => mockDeleteUseCase(uuid: any(named: 'uuid')));
      });

      test('calls deleteUseCase and updating deletingIds on success', () async {
        // Arrange (Initial state Success)
        final people = [person];
        when(() => mockWatchUseCase()).thenAnswer((_) => Stream.value(people));
        cubit = PersistentCubit(
          watchUseCase: mockWatchUseCase,
          deleteUseCase: mockDeleteUseCase,
          deleteAllUseCase: mockDeleteAllUseCase,
        );
        await cubit.stream.first;

        when(
          () => mockDeleteUseCase(uuid: any(named: 'uuid')),
        ).thenAnswer((_) async => const Success(unit));

        // Assert
        final expectation = expectLater(
          cubit.stream,
          emitsInOrder([
            // 1. Add uuid to deletingIds
            isA<PersistentSuccess>().having(
              (s) => s.deletingIds,
              'deletingIds',
              contains(uuid),
            ),
            // 2. Remove uuid from deletingIds and set success message
            isA<PersistentSuccess>()
                .having(
                  (s) => s.deletingIds,
                  'deletingIds',
                  isNot(contains(uuid)),
                )
                .having(
                  (s) => s.successMessage,
                  'successMessage',
                  "Pessoa deletada com sucesso",
                ),
          ]),
        );

        // Act
        final future = cubit.deletePerson(uuid: uuid);

        await expectation;
        await future;
        verify(() => mockDeleteUseCase(uuid: uuid)).called(1);
      });

      test('updates deletingIds and sets errorMessage on failure', () async {
        // Arrange (Initial state Success)
        final people = [person];
        when(() => mockWatchUseCase()).thenAnswer((_) => Stream.value(people));
        cubit = PersistentCubit(
          watchUseCase: mockWatchUseCase,
          deleteUseCase: mockDeleteUseCase,
          deleteAllUseCase: mockDeleteAllUseCase,
        );
        await cubit.stream.first;

        when(
          () => mockDeleteUseCase(uuid: any(named: 'uuid')),
        ).thenAnswer((_) async => Error(CacheFailure('Erro ao deletar')));

        // Assert
        final expectation = expectLater(
          cubit.stream,
          emitsInOrder([
            // 1. Add uuid
            isA<PersistentSuccess>().having(
              (s) => s.deletingIds,
              'deletingIds',
              contains(uuid),
            ),
            // 2. Remove uuid and set error message
            isA<PersistentSuccess>()
                .having(
                  (s) => s.deletingIds,
                  'deletingIds',
                  isNot(contains(uuid)),
                )
                .having(
                  (s) => s.errorMessage,
                  'errorMessage',
                  'Erro ao deletar',
                ),
          ]),
        );

        // Act
        final future = cubit.deletePerson(uuid: uuid);

        await expectation;
        await future;
      });
    });

    group('deleteAllPeople', () {
      test('does nothing when state is not PersistentSuccess', () async {
        // Arrange (Initial state Empty)
        when(() => mockWatchUseCase()).thenAnswer((_) => Stream.value([]));
        cubit = PersistentCubit(
          watchUseCase: mockWatchUseCase,
          deleteUseCase: mockDeleteUseCase,
          deleteAllUseCase: mockDeleteAllUseCase,
        );
        await cubit.stream.first;

        // Act
        await cubit.deleteAllPeople();

        // Assert
        verifyNever(() => mockDeleteAllUseCase());
      });

      test(
        'calls deleteAllUseCase and emits PersistentEmpty on success',
        () async {
          // Arrange (Initial state Success)
          final people = [PersonEntity.fake()];
          when(
            () => mockWatchUseCase(),
          ).thenAnswer((_) => Stream.value(people));
          cubit = PersistentCubit(
            watchUseCase: mockWatchUseCase,
            deleteUseCase: mockDeleteUseCase,
            deleteAllUseCase: mockDeleteAllUseCase,
          );
          await cubit.stream.first;

          when(
            () => mockDeleteAllUseCase(),
          ).thenAnswer((_) async => const Success(unit));

          // Assert
          final expectation = expectLater(
            cubit.stream,
            emitsInOrder([isA<PersistentLoading>(), isA<PersistentEmpty>()]),
          );

          // Act
          final future = cubit.deleteAllPeople();

          await expectation;
          await future;
          verify(() => mockDeleteAllUseCase()).called(1);
        },
      );

      test('emits errorMessage on failure', () async {
        // Arrange (Initial state Success)
        final people = [PersonEntity.fake()];
        when(() => mockWatchUseCase()).thenAnswer((_) => Stream.value(people));
        cubit = PersistentCubit(
          watchUseCase: mockWatchUseCase,
          deleteUseCase: mockDeleteUseCase,
          deleteAllUseCase: mockDeleteAllUseCase,
        );
        await cubit.stream.first;

        when(
          () => mockDeleteAllUseCase(),
        ).thenAnswer((_) async => Error(CacheFailure('Erro ao limpar')));

        // Assert
        final expectation = expectLater(
          cubit.stream,
          emitsInOrder([
            isA<PersistentLoading>(),
            isA<PersistentSuccess>().having(
              (s) => s.errorMessage,
              'errorMessage',
              'Erro ao limpar',
            ),
          ]),
        );

        // Act
        final future = cubit.deleteAllPeople();

        await expectation;
        await future;
      });
    });
  });
}
