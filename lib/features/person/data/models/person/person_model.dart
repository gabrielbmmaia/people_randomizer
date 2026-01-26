import 'package:isar_community/isar.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:people_randomizer/features/person/data/models/coordinates/coordinates_model.dart';
import 'package:people_randomizer/features/person/data/models/dob/dob_model.dart';
import 'package:people_randomizer/features/person/data/models/id/id_model.dart';
import 'package:people_randomizer/features/person/data/models/location/location_model.dart';
import 'package:people_randomizer/features/person/data/models/login/login_model.dart';
import 'package:people_randomizer/features/person/data/models/name/name_model.dart';
import 'package:people_randomizer/features/person/data/models/picture/picture_model.dart';
import 'package:people_randomizer/features/person/data/models/street/street_model.dart';
import 'package:people_randomizer/features/person/data/models/timezone/timezone_model.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';

part 'person_model.g.dart';

@Collection()
@JsonSerializable(explicitToJson: true)
class PersonModel extends PersonEntity {
  @JsonKey(includeFromJson: false, includeToJson: false)
  Id isarId = Isar.autoIncrement;
  @override
  final String gender;
  @override
  final NameModel name;
  @override
  final LocationModel location;
  @override
  final String email;
  @override
  final LoginModel login;
  @override
  final DobModel dob;
  @override
  final DobModel registered;
  @override
  final String phone;
  @override
  final String cell;
  @override
  @JsonKey(name: 'id')
  final IdModel idInfo;
  @override
  final PictureModel picture;
  @override
  final String nat;

  PersonModel({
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
  }) : super(
         gender: gender,
         name: name,
         location: location,
         email: email,
         login: login,
         dob: dob,
         registered: registered,
         phone: phone,
         cell: cell,
         idInfo: idInfo,
         picture: picture,
         nat: nat,
       );

  factory PersonModel.fromJson(Map<String, dynamic> json) =>
      _$PersonModelFromJson(json);

  Map<String, dynamic> toJson() => _$PersonModelToJson(this);

  factory PersonModel.fromEntity(PersonEntity entity) => PersonModel(
    gender: entity.gender,
    name: NameModel.fromEntity(entity.name),
    location: LocationModel.fromEntity(entity.location),
    email: entity.email,
    login: LoginModel.fromEntity(entity.login),
    dob: DobModel.fromEntity(entity.dob),
    registered: DobModel.fromEntity(entity.registered),
    phone: entity.phone,
    cell: entity.cell,
    idInfo: IdModel.fromEntity(entity.idInfo),
    picture: PictureModel.fromEntity(entity.picture),
    nat: entity.nat,
  );
}
