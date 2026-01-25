import 'package:json_annotation/json_annotation.dart';
import 'package:people_randomizer/features/person/domain/entities/street_entity.dart';

part 'street_model.g.dart';

@JsonSerializable()
class StreetModel extends StreetEntity {
  @override
  final int number;
  
  @override
  final String name;

  const StreetModel({
    required this.number,
    required this.name,
  }) : super(number: number, name: name);

  factory StreetModel.fromJson(Map<String, dynamic> json) =>
      _$StreetModelFromJson(json);

  Map<String, dynamic> toJson() => _$StreetModelToJson(this);
}
