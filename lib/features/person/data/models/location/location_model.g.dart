// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_model.dart';

// **************************************************************************
// IsarEmbeddedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const LocationModelSchema = Schema(
  name: r'LocationModel',
  id: 5574495368489612639,
  properties: {
    r'city': PropertySchema(id: 0, name: r'city', type: IsarType.string),
    r'coordinates': PropertySchema(
      id: 1,
      name: r'coordinates',
      type: IsarType.object,

      target: r'CoordinatesModel',
    ),
    r'country': PropertySchema(id: 2, name: r'country', type: IsarType.string),
    r'postcode': PropertySchema(
      id: 3,
      name: r'postcode',
      type: IsarType.string,
    ),
    r'state': PropertySchema(id: 4, name: r'state', type: IsarType.string),
    r'street': PropertySchema(
      id: 5,
      name: r'street',
      type: IsarType.object,

      target: r'StreetModel',
    ),
    r'timezone': PropertySchema(
      id: 6,
      name: r'timezone',
      type: IsarType.object,

      target: r'TimezoneModel',
    ),
  },

  estimateSize: _locationModelEstimateSize,
  serialize: _locationModelSerialize,
  deserialize: _locationModelDeserialize,
  deserializeProp: _locationModelDeserializeProp,
);

int _locationModelEstimateSize(
  LocationModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.city.length * 3;
  {
    final value = object.coordinates;
    if (value != null) {
      bytesCount +=
          3 +
          CoordinatesModelSchema.estimateSize(
            value,
            allOffsets[CoordinatesModel]!,
            allOffsets,
          );
    }
  }
  bytesCount += 3 + object.country.length * 3;
  bytesCount += 3 + object.postcode.length * 3;
  bytesCount += 3 + object.state.length * 3;
  {
    final value = object.street;
    if (value != null) {
      bytesCount +=
          3 +
          StreetModelSchema.estimateSize(
            value,
            allOffsets[StreetModel]!,
            allOffsets,
          );
    }
  }
  {
    final value = object.timezone;
    if (value != null) {
      bytesCount +=
          3 +
          TimezoneModelSchema.estimateSize(
            value,
            allOffsets[TimezoneModel]!,
            allOffsets,
          );
    }
  }
  return bytesCount;
}

void _locationModelSerialize(
  LocationModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.city);
  writer.writeObject<CoordinatesModel>(
    offsets[1],
    allOffsets,
    CoordinatesModelSchema.serialize,
    object.coordinates,
  );
  writer.writeString(offsets[2], object.country);
  writer.writeString(offsets[3], object.postcode);
  writer.writeString(offsets[4], object.state);
  writer.writeObject<StreetModel>(
    offsets[5],
    allOffsets,
    StreetModelSchema.serialize,
    object.street,
  );
  writer.writeObject<TimezoneModel>(
    offsets[6],
    allOffsets,
    TimezoneModelSchema.serialize,
    object.timezone,
  );
}

LocationModel _locationModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = LocationModel(
    city: reader.readStringOrNull(offsets[0]) ?? '',
    coordinates: reader.readObjectOrNull<CoordinatesModel>(
      offsets[1],
      CoordinatesModelSchema.deserialize,
      allOffsets,
    ),
    country: reader.readStringOrNull(offsets[2]) ?? '',
    postcode: reader.readStringOrNull(offsets[3]) ?? '',
    state: reader.readStringOrNull(offsets[4]) ?? '',
    street: reader.readObjectOrNull<StreetModel>(
      offsets[5],
      StreetModelSchema.deserialize,
      allOffsets,
    ),
    timezone: reader.readObjectOrNull<TimezoneModel>(
      offsets[6],
      TimezoneModelSchema.deserialize,
      allOffsets,
    ),
  );
  return object;
}

P _locationModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset) ?? '') as P;
    case 1:
      return (reader.readObjectOrNull<CoordinatesModel>(
            offset,
            CoordinatesModelSchema.deserialize,
            allOffsets,
          ))
          as P;
    case 2:
      return (reader.readStringOrNull(offset) ?? '') as P;
    case 3:
      return (reader.readStringOrNull(offset) ?? '') as P;
    case 4:
      return (reader.readStringOrNull(offset) ?? '') as P;
    case 5:
      return (reader.readObjectOrNull<StreetModel>(
            offset,
            StreetModelSchema.deserialize,
            allOffsets,
          ))
          as P;
    case 6:
      return (reader.readObjectOrNull<TimezoneModel>(
            offset,
            TimezoneModelSchema.deserialize,
            allOffsets,
          ))
          as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension LocationModelQueryFilter
    on QueryBuilder<LocationModel, LocationModel, QFilterCondition> {
  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition> cityEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'city',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  cityGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'city',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  cityLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'city',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition> cityBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'city',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  cityStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'city',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  cityEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'city',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  cityContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'city',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition> cityMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'city',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  cityIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'city', value: ''),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  cityIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'city', value: ''),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  coordinatesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'coordinates'),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  coordinatesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'coordinates'),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  countryEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'country',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  countryGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'country',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  countryLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'country',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  countryBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'country',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  countryStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'country',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  countryEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'country',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  countryContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'country',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  countryMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'country',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  countryIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'country', value: ''),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  countryIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'country', value: ''),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  postcodeEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'postcode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  postcodeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'postcode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  postcodeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'postcode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  postcodeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'postcode',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  postcodeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'postcode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  postcodeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'postcode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  postcodeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'postcode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  postcodeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'postcode',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  postcodeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'postcode', value: ''),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  postcodeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'postcode', value: ''),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  stateEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'state',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  stateGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'state',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  stateLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'state',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  stateBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'state',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  stateStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'state',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  stateEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'state',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  stateContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'state',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  stateMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'state',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  stateIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'state', value: ''),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  stateIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'state', value: ''),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  streetIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'street'),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  streetIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'street'),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  timezoneIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'timezone'),
      );
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition>
  timezoneIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'timezone'),
      );
    });
  }
}

extension LocationModelQueryObject
    on QueryBuilder<LocationModel, LocationModel, QFilterCondition> {
  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition> coordinates(
    FilterQuery<CoordinatesModel> q,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'coordinates');
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition> street(
    FilterQuery<StreetModel> q,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'street');
    });
  }

  QueryBuilder<LocationModel, LocationModel, QAfterFilterCondition> timezone(
    FilterQuery<TimezoneModel> q,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'timezone');
    });
  }
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationModel _$LocationModelFromJson(Map<String, dynamic> json) =>
    LocationModel(
      street: json['street'] == null
          ? null
          : StreetModel.fromJson(json['street'] as Map<String, dynamic>),
      city: json['city'] as String? ?? '',
      state: json['state'] as String? ?? '',
      country: json['country'] as String? ?? '',
      postcode: json['postcode'] == null
          ? ''
          : const PostcodeConverter().fromJson(json['postcode']),
      coordinates: json['coordinates'] == null
          ? null
          : CoordinatesModel.fromJson(
              json['coordinates'] as Map<String, dynamic>,
            ),
      timezone: json['timezone'] == null
          ? null
          : TimezoneModel.fromJson(json['timezone'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LocationModelToJson(LocationModel instance) =>
    <String, dynamic>{
      'street': instance.street?.toJson(),
      'city': instance.city,
      'state': instance.state,
      'country': instance.country,
      'postcode': const PostcodeConverter().toJson(instance.postcode),
      'coordinates': instance.coordinates?.toJson(),
      'timezone': instance.timezone?.toJson(),
    };
