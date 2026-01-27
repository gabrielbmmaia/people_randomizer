import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:people_randomizer/core/errors/failures.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';
import 'package:people_randomizer/features/person/domain/usecases/fetch_and_save_new_person_usecase.dart';
import 'package:people_randomizer/features/person/domain/usecases/watch_persistent_people_usecase.dart';
import 'package:people_randomizer/features/person/presentation/cubits/home/home_cubit.dart';
import 'package:people_randomizer/features/person/presentation/cubits/home/home_state.dart';

class MockFetchAndSaveNewPersonUseCase extends Mock
    implements FetchAndSaveNewPersonUseCase {}

class MockWatchPersistentPeopleUseCase extends Mock
    implements WatchPersistentPeopleUseCase {}

void main() {
  late HomeCubit cubit;
  late MockFetchAndSaveNewPersonUseCase mockFetchUseCase;
  late MockWatchPersistentPeopleUseCase mockWatchUseCase;

  setUpAll(() {
    AutomatedTestWidgetsFlutterBinding.ensureInitialized();
  });

  setUp(() {
    mockFetchUseCase = MockFetchAndSaveNewPersonUseCase();
    mockWatchUseCase = MockWatchPersistentPeopleUseCase();
  });

  tearDown(() {
    cubit.close();
  });

  group('HomeCubit', () {
    test('initial state is HomeInitial', () {
      when(
        () => mockWatchUseCase(newestFirst: any(named: 'newestFirst')),
      ).thenAnswer((_) => Stream.value([]));

      cubit = HomeCubit(
        fetchAndSaveNewPersonUseCase: mockFetchUseCase,
        watchPersistentPeopleUseCase: mockWatchUseCase,
      );

      expect(cubit.state, isA<HomeInitial>());
    });

    group('stream initialization', () {
      test('emits HomeSuccess when stream emits people', () async {
        // Arrange
        final people = [PersonEntity.fake()];
        when(
          () => mockWatchUseCase(newestFirst: true),
        ).thenAnswer((_) => Stream.value(people));

        // Act
        cubit = HomeCubit(
          fetchAndSaveNewPersonUseCase: mockFetchUseCase,
          watchPersistentPeopleUseCase: mockWatchUseCase,
        );

        // Assert
        await expectLater(
          cubit.stream,
          emits(isA<HomeSuccess>().having((s) => s.people, 'people', people)),
        );
      });

      test('emits HomeError when stream emits error', () async {
        // Arrange
        when(
          () => mockWatchUseCase(newestFirst: true),
        ).thenAnswer((_) => Stream.error('Database Error'));

        // Act
        cubit = HomeCubit(
          fetchAndSaveNewPersonUseCase: mockFetchUseCase,
          watchPersistentPeopleUseCase: mockWatchUseCase,
        );

        // Assert
        await expectLater(
          cubit.stream,
          emits(
            isA<HomeError>().having(
              (s) => s.message,
              'message',
              'Database Error',
            ),
          ),
        );
      });
    });

    group('startTicker', () {
      test('calls fetchNewPerson immediately', () {
        fakeAsync((async) {
          // Arrange
          when(
            () => mockWatchUseCase(newestFirst: true),
          ).thenAnswer((_) => Stream.value([]));
          when(() => mockFetchUseCase()).thenAnswer((_) async => Success(unit));

          cubit = HomeCubit(
            fetchAndSaveNewPersonUseCase: mockFetchUseCase,
            watchPersistentPeopleUseCase: mockWatchUseCase,
          );

          // Act
          cubit.startTicker(const TestVSync());
          async.flushMicrotasks();

          // Assert
          verify(() => mockFetchUseCase()).called(1);
        });
      });

      test('emits HomeError when fetchNewPerson fails', () {
        fakeAsync((async) {
          // Arrange
          when(
            () => mockWatchUseCase(newestFirst: true),
          ).thenAnswer((_) => Stream.value([]));
          when(
            () => mockFetchUseCase(),
          ).thenAnswer((_) async => Error(ServerFailure()));

          cubit = HomeCubit(
            fetchAndSaveNewPersonUseCase: mockFetchUseCase,
            watchPersistentPeopleUseCase: mockWatchUseCase,
          );

          // Act
          cubit.startTicker(const TestVSync());
          async.flushMicrotasks();

          // Assert
          expect(cubit.state, isA<HomeError>());
        });
      });
    });

    group('pauseTicker', () {
      // Basic test to ensure no errors logic logic (state reset)
      test('resets state variables', () {
        when(
          () => mockWatchUseCase(newestFirst: true),
        ).thenAnswer((_) => Stream.value([]));

        cubit = HomeCubit(
          fetchAndSaveNewPersonUseCase: mockFetchUseCase,
          watchPersistentPeopleUseCase: mockWatchUseCase,
        );

        cubit.pauseTicker();
        // Since reset is internal state (isBusy, times), we can't easily verify without
        // reflection or exposing state. But we verify it runs without error.
        expect(cubit.state, isA<HomeInitial>());
      });
    });
  });
}
