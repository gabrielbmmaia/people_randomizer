import 'package:isar_community/isar.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:people_randomizer/features/person/domain/entities/coordinates_entity.dart';

part 'coordinates_model.g.dart';

@Embedded()
@JsonSerializable()
class CoordinatesModel extends CoordinatesEntity {
  @override
  final String latitude;

  @override
  final String longitude;

  CoordinatesModel({this.latitude = '', this.longitude = ''})
    : super(latitude: latitude, longitude: longitude);

  factory CoordinatesModel.fromJson(Map<String, dynamic> json) =>
      _$CoordinatesModelFromJson(json);

  Map<String, dynamic> toJson() => _$CoordinatesModelToJson(this);

  factory CoordinatesModel.fromEntity(CoordinatesEntity entity) =>
      CoordinatesModel(latitude: entity.latitude, longitude: entity.longitude);
}
