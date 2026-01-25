import 'package:json_annotation/json_annotation.dart';
import 'package:people_randomizer/features/person/data/models/dob/dob_model.dart';
import 'package:people_randomizer/features/person/data/models/id/id_model.dart';
import 'package:people_randomizer/features/person/data/models/location/location_model.dart';
import 'package:people_randomizer/features/person/data/models/login/login_model.dart';
import 'package:people_randomizer/features/person/data/models/name/name_model.dart';
import 'package:people_randomizer/features/person/data/models/picture/picture_model.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';

part 'person_model.g.dart';

@JsonSerializable(explicitToJson: true)
class PersonModel extends PersonEntity {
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
  final IdModel id;
  
  @override
  final PictureModel picture;
  
  @override
  final String nat;

  const PersonModel({
    required this.gender,
    required this.name,
    required this.location,
    required this.email,
    required this.login,
    required this.dob,
    required this.registered,
    required this.phone,
    required this.cell,
    required this.id,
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
    id: id,
    picture: picture,
    nat: nat,
  );

  factory PersonModel.fromJson(Map<String, dynamic> json) =>
      _$PersonModelFromJson(json);

  Map<String, dynamic> toJson() => _$PersonModelToJson(this);
}
