import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:people_randomizer/features/person/domain/repositories/person_repository.dart';
import 'package:people_randomizer/features/person/domain/usecases/fetch_and_save_new_person_usecase.dart';

class MockPersonRepository extends Mock implements PersonRepository {}

void main() {
  late FetchAndSaveNewPersonUseCase useCase;
  late MockPersonRepository mockRepository;

  setUp(() {
    mockRepository = MockPersonRepository();
    useCase = FetchAndSaveNewPersonUseCase(repository: mockRepository);
  });

  test('should call fetchAndSaveNewPerson on repository', () async {
    // Arrange
    when(
      () => mockRepository.fetchAndSaveNewPerson(),
    ).thenAnswer((_) async => Success(unit));

    // Act
    final result = await useCase();

    // Assert
    expect(result, const Success(unit));
    verify(() => mockRepository.fetchAndSaveNewPerson()).called(1);
    verifyNoMoreInteractions(mockRepository);
  });
}
