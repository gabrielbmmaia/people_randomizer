import 'package:isar_community/isar.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:people_randomizer/features/person/domain/entities/dob_entity.dart';

part 'dob_model.g.dart';

@Embedded()
@JsonSerializable()
class DobModel extends DobEntity {
  @override
  final String date;

  @override
  final int age;

  DobModel({this.date = '', this.age = 0}) : super(date: date, age: age);

  factory DobModel.fromJson(Map<String, dynamic> json) =>
      _$DobModelFromJson(json);

  Map<String, dynamic> toJson() => _$DobModelToJson(this);

  factory DobModel.fromEntity(DobEntity entity) =>
      DobModel(date: entity.date, age: entity.age);
}
