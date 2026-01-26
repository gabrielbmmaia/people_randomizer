import 'package:intl/intl.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';

extension PersonFormattingExtension on PersonEntity {
  String get birthDateBr {
    final birthDate = DateTime.parse(dob.date);
    return DateFormat('dd/MM/yyyy').format(birthDate);
  }

  String get registeredDateBr {
    final registeredDate = DateTime.parse(registered.date);
    return DateFormat('dd/MM/yyyy HH:mm:ss').format(registeredDate);
  }
}
