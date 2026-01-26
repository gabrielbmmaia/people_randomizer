import 'package:isar_community/isar.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:people_randomizer/features/person/domain/entities/id_entity.dart';

part 'id_model.g.dart';

@Embedded()
@JsonSerializable()
class IdModel extends IdEntity {
  @override
  final String name;

  @override
  final String? value;

  IdModel({this.name = '', this.value}) : super(name: name, value: value);

  factory IdModel.fromJson(Map<String, dynamic> json) =>
      _$IdModelFromJson(json);

  Map<String, dynamic> toJson() => _$IdModelToJson(this);

  factory IdModel.fromEntity(IdEntity entity) =>
      IdModel(name: entity.name, value: entity.value);
}
