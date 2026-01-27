import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';
import 'package:people_randomizer/features/person/domain/repositories/person_repository.dart';
import 'package:people_randomizer/features/person/domain/usecases/watch_persistent_people_usecase.dart';

class MockPersonRepository extends Mock implements PersonRepository {}

void main() {
  late WatchPersistentPeopleUseCase useCase;
  late MockPersonRepository mockRepository;

  setUp(() {
    mockRepository = MockPersonRepository();
    useCase = WatchPersistentPeopleUseCase(repository: mockRepository);
  });

  test(
    'should call watchSavedPeople on repository with correct parameters',
    () {
      // Arrange
      final tPeople = [PersonEntity.fake()];
      when(
        () => mockRepository.watchSavedPeople(
          newestFirst: any(named: 'newestFirst'),
        ),
      ).thenAnswer((_) => Stream.value(tPeople));

      // Act
      final result = useCase(newestFirst: true);

      // Assert
      expect(result, emits(tPeople));
      verify(
        () => mockRepository.watchSavedPeople(newestFirst: true),
      ).called(1);
      verifyNoMoreInteractions(mockRepository);
    },
  );

  test(
    'should call watchSavedPeople on repository with default parameters',
    () {
      // Arrange
      final tPeople = [PersonEntity.fake()];
      when(
        () => mockRepository.watchSavedPeople(
          newestFirst: any(named: 'newestFirst'),
        ),
      ).thenAnswer((_) => Stream.value(tPeople));

      // Act
      final result = useCase();

      // Assert
      expect(result, emits(tPeople));
      verify(
        () => mockRepository.watchSavedPeople(newestFirst: false),
      ).called(1);
      verifyNoMoreInteractions(mockRepository);
    },
  );
}
