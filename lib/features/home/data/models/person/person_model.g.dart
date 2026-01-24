// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'person_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PersonModel _$PersonModelFromJson(Map<String, dynamic> json) => PersonModel(
  gender: json['gender'] as String,
  name: NameModel.fromJson(json['name'] as Map<String, dynamic>),
  location: LocationModel.fromJson(json['location'] as Map<String, dynamic>),
  email: json['email'] as String,
  login: LoginModel.fromJson(json['login'] as Map<String, dynamic>),
  dob: DobModel.fromJson(json['dob'] as Map<String, dynamic>),
  registered: DobModel.fromJson(json['registered'] as Map<String, dynamic>),
  phone: json['phone'] as String,
  cell: json['cell'] as String,
  id: IdModel.fromJson(json['id'] as Map<String, dynamic>),
  picture: PictureModel.fromJson(json['picture'] as Map<String, dynamic>),
  nat: json['nat'] as String,
);

Map<String, dynamic> _$PersonModelToJson(PersonModel instance) =>
    <String, dynamic>{
      'gender': instance.gender,
      'name': instance.name.toJson(),
      'location': instance.location.toJson(),
      'email': instance.email,
      'login': instance.login.toJson(),
      'dob': instance.dob.toJson(),
      'registered': instance.registered.toJson(),
      'phone': instance.phone,
      'cell': instance.cell,
      'id': instance.id.toJson(),
      'picture': instance.picture.toJson(),
      'nat': instance.nat,
    };
