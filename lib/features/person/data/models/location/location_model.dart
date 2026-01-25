import 'package:json_annotation/json_annotation.dart';
import 'package:people_randomizer/features/person/data/models/coordinates/coordinates_model.dart';
import 'package:people_randomizer/features/person/data/models/street/street_model.dart';
import 'package:people_randomizer/features/person/data/models/timezone/timezone_model.dart';
import 'package:people_randomizer/features/person/domain/entities/location_entity.dart';

part 'location_model.g.dart';

// Conversor customizado para postcode que pode vir como int ou String da API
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

@JsonSerializable(explicitToJson: true)
class LocationModel extends LocationEntity {
  @override
  final StreetModel street;
  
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
  final CoordinatesModel coordinates;
  
  @override
  final TimezoneModel timezone;

  const LocationModel({
    required this.street,
    required this.city,
    required this.state,
    required this.country,
    required this.postcode,
    required this.coordinates,
    required this.timezone,
  }) : super(
    street: street,
    city: city,
    state: state,
    country: country,
    postcode: postcode,
    coordinates: coordinates,
    timezone: timezone,
  );

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);

  Map<String, dynamic> toJson() => _$LocationModelToJson(this);
}
