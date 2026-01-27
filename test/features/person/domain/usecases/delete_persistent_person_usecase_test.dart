import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:people_randomizer/features/person/domain/repositories/person_repository.dart';
import 'package:people_randomizer/features/person/domain/usecases/delete_persistent_person_usecase.dart';

class MockPersonRepository extends Mock implements PersonRepository {}

void main() {
  late DeletePersistentPersonUseCase useCase;
  late MockPersonRepository mockRepository;

  setUp(() {
    mockRepository = MockPersonRepository();
    useCase = DeletePersistentPersonUseCase(repository: mockRepository);
  });

  test(
    'should call deletePersistentPerson on repository with correct uuid',
    () async {
      // Arrange
      const tUuid = 'test-uuid';
      when(
        () => mockRepository.deletePersistentPerson(uuid: tUuid),
      ).thenAnswer((_) async => Success(unit));

      // Act
      final result = await useCase(uuid: tUuid);

      // Assert
      expect(result, const Success(unit));
      verify(
        () => mockRepository.deletePersistentPerson(uuid: tUuid),
      ).called(1);
      verifyNoMoreInteractions(mockRepository);
    },
  );
}
