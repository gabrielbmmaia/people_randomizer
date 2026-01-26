import 'package:isar_community/isar.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:people_randomizer/features/person/domain/entities/timezone_entity.dart';

part 'timezone_model.g.dart';

@Embedded()
@JsonSerializable()
class TimezoneModel extends TimezoneEntity {
  @override
  final String offset;

  @override
  final String description;

  TimezoneModel({this.offset = '', this.description = ''})
    : super(offset: offset, description: description);

  factory TimezoneModel.fromJson(Map<String, dynamic> json) =>
      _$TimezoneModelFromJson(json);

  Map<String, dynamic> toJson() => _$TimezoneModelToJson(this);

  factory TimezoneModel.fromEntity(TimezoneEntity entity) =>
      TimezoneModel(offset: entity.offset, description: entity.description);
}
