import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';
import 'package:people_randomizer/features/person/domain/repositories/person_repository.dart';
import 'package:people_randomizer/features/person/domain/usecases/save_person_usecase.dart';

class MockPersonRepository extends Mock implements PersonRepository {}

void main() {
  late SavePersonUseCase useCase;
  late MockPersonRepository mockRepository;

  setUp(() {
    mockRepository = MockPersonRepository();
    useCase = SavePersonUseCase(repository: mockRepository);
  });

  setUpAll(() {
    registerFallbackValue(PersonEntity.fake());
  });

  test(
    'should call savePerson on repository with correct person entity',
    () async {
      // Arrange
      final tPerson = PersonEntity.fake();
      when(
        () => mockRepository.savePerson(person: any(named: 'person')),
      ).thenAnswer((_) async => Success(unit));

      // Act
      final result = await useCase(person: tPerson);

      // Assert
      expect(result, const Success(unit));
      verify(() => mockRepository.savePerson(person: tPerson)).called(1);
      verifyNoMoreInteractions(mockRepository);
    },
  );
}
