// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationModel _$LocationModelFromJson(Map<String, dynamic> json) =>
    LocationModel(
      street: StreetModel.fromJson(json['street'] as Map<String, dynamic>),
      city: json['city'] as String,
      state: json['state'] as String,
      country: json['country'] as String,
      postcode: const PostcodeConverter().fromJson(json['postcode']),
      coordinates: CoordinatesModel.fromJson(
        json['coordinates'] as Map<String, dynamic>,
      ),
      timezone: TimezoneModel.fromJson(
        json['timezone'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$LocationModelToJson(LocationModel instance) =>
    <String, dynamic>{
      'street': instance.street.toJson(),
      'city': instance.city,
      'state': instance.state,
      'country': instance.country,
      'postcode': const PostcodeConverter().toJson(instance.postcode),
      'coordinates': instance.coordinates.toJson(),
      'timezone': instance.timezone.toJson(),
    };
