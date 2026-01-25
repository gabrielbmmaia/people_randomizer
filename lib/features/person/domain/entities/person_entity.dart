import 'package:people_randomizer/features/person/domain/entities/dob_entity.dart';
import 'package:people_randomizer/features/person/domain/entities/id_entity.dart';
import 'package:people_randomizer/features/person/domain/entities/location_entity.dart';
import 'package:people_randomizer/features/person/domain/entities/login_entity.dart';
import 'package:people_randomizer/features/person/domain/entities/name_entity.dart';
import 'package:people_randomizer/features/person/domain/entities/picture_entity.dart';

class PersonEntity {
  final String gender;
  final NameEntity name;
  final LocationEntity location;
  final String email;
  final LoginEntity login;
  final DobEntity dob;
  final DobEntity registered;
  final String phone;
  final String cell;
  final IdEntity idInfo;
  final PictureEntity picture;
  final String nat;

  const PersonEntity({
    required this.gender,
    required this.name,
    required this.location,
    required this.email,
    required this.login,
    required this.dob,
    required this.registered,
    required this.phone,
    required this.cell,
    required this.idInfo,
    required this.picture,
    required this.nat,
  });

  factory PersonEntity.fake() => PersonEntity(
    gender: 'male',
    name: NameEntity.fake(),
    location: LocationEntity.fake(),
    email: 'john.doe@example.com',
    login: LoginEntity.fake(),
    dob: DobEntity.fake(),
    registered: DobEntity.fake(),
    phone: '(555) 123-4567',
    cell: '(555) 987-6543',
    idInfo: IdEntity.fake(),
    picture: PictureEntity.fake(),
    nat: 'US',
  );
}
