import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:people_randomizer/features/person/domain/repositories/person_repository.dart';
import 'package:people_randomizer/features/person/domain/usecases/watch_person_exists_usecase.dart';

class MockPersonRepository extends Mock implements PersonRepository {}

void main() {
  late WatchPersonExistsUseCase useCase;
  late MockPersonRepository mockRepository;

  setUp(() {
    mockRepository = MockPersonRepository();
    useCase = WatchPersonExistsUseCase(repository: mockRepository);
  });

  test('should call watchPersonExists on repository with correct uuid', () {
    // Arrange
    const tUuid = 'test-uuid';
    when(
      () => mockRepository.watchPersonExists(uuid: tUuid),
    ).thenAnswer((_) => Stream.value(true));

    // Act
    final result = useCase(uuid: tUuid);

    // Assert
    expect(result, emits(true));
    verify(() => mockRepository.watchPersonExists(uuid: tUuid)).called(1);
    verifyNoMoreInteractions(mockRepository);
  });
}
