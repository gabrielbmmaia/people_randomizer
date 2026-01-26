import 'package:isar_community/isar.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:people_randomizer/features/person/domain/entities/street_entity.dart';

part 'street_model.g.dart';

@Embedded()
@JsonSerializable()
class StreetModel extends StreetEntity {
  @override
  final int number;

  @override
  final String name;

  StreetModel({this.number = 0, this.name = ''})
    : super(number: number, name: name);

  factory StreetModel.fromJson(Map<String, dynamic> json) =>
      _$StreetModelFromJson(json);

  Map<String, dynamic> toJson() => _$StreetModelToJson(this);

  factory StreetModel.fromEntity(StreetEntity entity) =>
      StreetModel(number: entity.number, name: entity.name);
}
