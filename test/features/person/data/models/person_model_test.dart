import 'package:flutter_test/flutter_test.dart';
import 'package:people_randomizer/features/person/data/models/person/person_model.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';

void main() {
  test('PersonModel.fromEntity should create valid model', () {
    // Arrange
    final entity = PersonEntity.fake();

    // Act
    final model = PersonModel.fromEntity(entity);

    // Assert
    expect(model.email, entity.email);
    expect(model.gender, entity.gender);
    expect(model.phone, entity.phone);
  });
}
