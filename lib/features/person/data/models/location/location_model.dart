import 'package:isar_community/isar.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:people_randomizer/features/person/data/models/coordinates/coordinates_model.dart';
import 'package:people_randomizer/features/person/data/models/street/street_model.dart';
import 'package:people_randomizer/features/person/data/models/timezone/timezone_model.dart';
import 'package:people_randomizer/features/person/domain/entities/location_entity.dart';

part 'location_model.g.dart';

@Embedded()
@JsonSerializable(explicitToJson: true)
class LocationModel extends LocationEntity {
  @override
  StreetModel? street;

  @override
  final String city;

  @override
  final String state;

  @override
  final String country;

  @override
  @PostcodeConverter()
  final String postcode;

  @override
  CoordinatesModel? coordinates;

  @override
  TimezoneModel? timezone;

  LocationModel({
    this.street,
    this.city = '',
    this.state = '',
    this.country = '',
    this.postcode = '',
    this.coordinates,
    this.timezone,
  }) : super(
         street: street ?? StreetModel(),
         city: city,
         state: state,
         country: country,
         postcode: postcode,
         coordinates: coordinates ?? CoordinatesModel(),
         timezone: timezone ?? TimezoneModel(),
       );

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);

  Map<String, dynamic> toJson() => _$LocationModelToJson(this);

  factory LocationModel.fromEntity(LocationEntity entity) => LocationModel(
    street: entity.street != null
        ? StreetModel.fromEntity(entity.street!)
        : null,
    city: entity.city,
    state: entity.state,
    country: entity.country,
    postcode: entity.postcode,
    coordinates: entity.coordinates != null
        ? CoordinatesModel.fromEntity(entity.coordinates!)
        : null,
    timezone: entity.timezone != null
        ? TimezoneModel.fromEntity(entity.timezone!)
        : null,
  );
}

class PostcodeConverter implements JsonConverter<String, dynamic> {
  const PostcodeConverter();

  @override
  String fromJson(dynamic value) {
    if (value == null) return '';
    return value.toString();
  }

  @override
  dynamic toJson(String value) => value;
}
