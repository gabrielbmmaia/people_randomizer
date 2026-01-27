import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:people_randomizer/features/person/domain/repositories/person_repository.dart';
import 'package:people_randomizer/features/person/domain/usecases/delete_all_people_usecase.dart';

class MockPersonRepository extends Mock implements PersonRepository {}

void main() {
  late DeleteAllPeopleUseCase useCase;
  late MockPersonRepository mockRepository;

  setUp(() {
    mockRepository = MockPersonRepository();
    useCase = DeleteAllPeopleUseCase(repository: mockRepository);
  });

  test('should call deleteAllPeople on repository', () async {
    // Arrange
    when(
      () => mockRepository.deleteAllPeople(),
    ).thenAnswer((_) async => Success(unit));

    // Act
    final result = await useCase();

    // Assert
    expect(result, const Success(unit));
    verify(() => mockRepository.deleteAllPeople()).called(1);
    verifyNoMoreInteractions(mockRepository);
  });
}
