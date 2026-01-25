import 'package:people_randomizer/features/person/domain/entities/coordinates_entity.dart';
import 'package:people_randomizer/features/person/domain/entities/street_entity.dart';
import 'package:people_randomizer/features/person/domain/entities/timezone_entity.dart';

class LocationEntity {
  final StreetEntity street;
  final String city;
  final String state;
  final String country;
  final String postcode;
  final CoordinatesEntity coordinates;
  final TimezoneEntity timezone;

  const LocationEntity({
    required this.street,
    required this.city,
    required this.state,
    required this.country,
    required this.postcode,
    required this.coordinates,
    required this.timezone,
  });

  factory LocationEntity.fake() => LocationEntity(
    street: StreetEntity.fake(),
    city: 'New York',
    state: 'New York',
    country: 'United States',
    postcode: '10001',
    coordinates: CoordinatesEntity.fake(),
    timezone: TimezoneEntity.fake(),
  );
}
