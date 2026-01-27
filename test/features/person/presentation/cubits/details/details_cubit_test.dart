import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:people_randomizer/core/errors/failures.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';
import 'package:people_randomizer/features/person/domain/usecases/delete_persistent_person_usecase.dart';
import 'package:people_randomizer/features/person/domain/usecases/save_person_usecase.dart';
import 'package:people_randomizer/features/person/domain/usecases/watch_person_exists_usecase.dart';
import 'package:people_randomizer/features/person/presentation/cubits/details/details_cubit.dart';
import 'package:people_randomizer/features/person/presentation/cubits/details/details_state.dart';

class MockDeletePersistentPersonUseCase extends Mock
    implements DeletePersistentPersonUseCase {}

class MockWatchPersonExistsUseCase extends Mock
    implements WatchPersonExistsUseCase {}

class MockSavePersonUseCase extends Mock implements SavePersonUseCase {}

void main() {
  late DetailsCubit cubit;
  late MockDeletePersistentPersonUseCase mockDeleteUseCase;
  late MockWatchPersonExistsUseCase mockWatchPersonExistsUseCase;
  late MockSavePersonUseCase mockSavePersonUseCase;

  setUpAll(() {
    registerFallbackValue(PersonEntity.fake());
  });

  setUp(() {
    mockDeleteUseCase = MockDeletePersistentPersonUseCase();
    mockWatchPersonExistsUseCase = MockWatchPersonExistsUseCase();
    mockSavePersonUseCase = MockSavePersonUseCase();

    cubit = DetailsCubit(
      deleteUseCase: mockDeleteUseCase,
      watchPersonExistsUseCase: mockWatchPersonExistsUseCase,
      savePersonUseCase: mockSavePersonUseCase,
    );
  });

  tearDown(() {
    cubit.close();
  });

  group('DetailsCubit', () {
    test('initial state is DetailsLoading', () {
      expect(cubit.state, isA<DetailsLoading>());
    });

    group('watchPersonExists', () {
      test(
        'emits [DetailsLoaded(isSaved: true)] when subscription emits true',
        () async {
          // Arrange
          when(
            () => mockWatchPersonExistsUseCase(uuid: any(named: 'uuid')),
          ).thenAnswer((_) => Stream.value(true));

          // Act
          cubit.watchPersonExists(uuid: 'test-uuid');

          // Assert
          await expectLater(
            cubit.stream,
            emitsInOrder([
              isA<DetailsLoaded>().having((s) => s.isSaved, 'isSaved', true),
            ]),
          );
        },
      );

      test(
        'emits [DetailsLoaded(isSaved: false)] when subscription emits false',
        () async {
          // Arrange
          when(
            () => mockWatchPersonExistsUseCase(uuid: any(named: 'uuid')),
          ).thenAnswer((_) => Stream.value(false));

          // Act
          cubit.watchPersonExists(uuid: 'test-uuid');

          // Assert
          await expectLater(
            cubit.stream,
            emitsInOrder([
              isA<DetailsLoaded>().having((s) => s.isSaved, 'isSaved', false),
            ]),
          );
        },
      );

      test('emits [DetailsError] when subscription emits error', () async {
        // Arrange
        when(
          () => mockWatchPersonExistsUseCase(uuid: any(named: 'uuid')),
        ).thenAnswer((_) => Stream.error('Error'));

        // Act
        cubit.watchPersonExists(uuid: 'test-uuid');

        // Assert
        await expectLater(
          cubit.stream,
          emitsInOrder([
            isA<DetailsError>().having((s) => s.message, 'message', 'Error'),
          ]),
        );
      });
    });

    group('togglePerson', () {
      final person = PersonEntity.fake();
      final uuid = person.login.uuid;

      test('does nothing when state is not DetailsLoaded', () async {
        // Act
        await cubit.togglePerson(person: person);

        // Assert
        expect(cubit.state, isA<DetailsLoading>());
        verifyNever(() => mockSavePersonUseCase(person: any(named: 'person')));
        verifyNever(() => mockDeleteUseCase(uuid: any(named: 'uuid')));
      });

      test('calls savePersonUseCase when isSaved is false', () async {
        // Arrange (Seed state)
        // Since we can't seed easily without emitting, we mock the stream to set initial state via watch
        when(
          () => mockWatchPersonExistsUseCase(uuid: any(named: 'uuid')),
        ).thenAnswer((_) => Stream.value(false));
        cubit.watchPersonExists(uuid: uuid);
        await cubit.stream.first; // Wait for initial state

        when(
          () => mockSavePersonUseCase(person: any(named: 'person')),
        ).thenAnswer((_) async => const Success(unit));

        // Act
        final future = cubit.togglePerson(person: person);

        // Assert
        await expectLater(
          cubit.stream,
          emits(
            isA<DetailsLoaded>()
                .having((s) => s.isSaved, 'isSaved', false)
                .having(
                  (s) => s.message,
                  'message',
                  "Pessoa salva com sucesso!",
                ),
          ),
        );
        await future;
        verify(() => mockSavePersonUseCase(person: person)).called(1);
        verifyNever(() => mockDeleteUseCase(uuid: any(named: 'uuid')));
      });

      test('calls deleteUseCase when isSaved is true', () async {
        // Arrange (Seed state)
        when(
          () => mockWatchPersonExistsUseCase(uuid: any(named: 'uuid')),
        ).thenAnswer((_) => Stream.value(true));
        cubit.watchPersonExists(uuid: uuid);
        await cubit.stream.first; // Wait for initial state

        when(
          () => mockDeleteUseCase(uuid: any(named: 'uuid')),
        ).thenAnswer((_) async => const Success(unit));

        // Act
        final future = cubit.togglePerson(person: person);

        // Assert
        await expectLater(
          cubit.stream,
          emits(
            isA<DetailsLoaded>()
                .having((s) => s.isSaved, 'isSaved', true)
                .having(
                  (s) => s.message,
                  'message',
                  "Pessoa removida com sucesso!",
                ),
          ),
        );
        await future;
        verify(() => mockDeleteUseCase(uuid: uuid)).called(1);
        verifyNever(() => mockSavePersonUseCase(person: any(named: 'person')));
      });

      test('emits errorMessage when save fails', () async {
        when(
          () => mockWatchPersonExistsUseCase(uuid: any(named: 'uuid')),
        ).thenAnswer((_) => Stream.value(false));
        cubit.watchPersonExists(uuid: uuid);
        await cubit.stream.first;

        when(
          () => mockSavePersonUseCase(person: any(named: 'person')),
        ).thenAnswer((_) async => Error(CacheFailure('Erro ao salvar')));

        // Act
        final future = cubit.togglePerson(person: person);

        // Assert
        await expectLater(
          cubit.stream,
          emits(
            isA<DetailsLoaded>()
                .having((s) => s.isSaved, 'isSaved', false)
                .having(
                  (s) => s.errorMessage,
                  'errorMessage',
                  'Erro ao salvar',
                ),
          ),
        );
        await future;
      });
    });
  });
}
