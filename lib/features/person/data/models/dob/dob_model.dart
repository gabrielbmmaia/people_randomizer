import 'package:json_annotation/json_annotation.dart';
import 'package:people_randomizer/features/person/domain/entities/dob_entity.dart';

part 'dob_model.g.dart';

@JsonSerializable()
class DobModel extends DobEntity {
  @override
  final String date;
  
  @override
  final int age;

  const DobModel({
    required this.date,
    required this.age,
  }) : super(date: date, age: age);

  factory DobModel.fromJson(Map<String, dynamic> json) => _$DobModelFromJson(json);
  Map<String, dynamic> toJson() => _$DobModelToJson(this);
}