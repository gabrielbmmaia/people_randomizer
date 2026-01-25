import 'package:json_annotation/json_annotation.dart';
import 'package:people_randomizer/features/person/domain/entities/id_entity.dart';

part 'id_model.g.dart';

@JsonSerializable()
class IdModel extends IdEntity {
  @override
  final String name;
  
  @override
  final String? value;

  const IdModel({
    required this.name,
    this.value,
  }) : super(name: name, value: value);

  factory IdModel.fromJson(Map<String, dynamic> json) => _$IdModelFromJson(json);
  Map<String, dynamic> toJson() => _$IdModelToJson(this);
}