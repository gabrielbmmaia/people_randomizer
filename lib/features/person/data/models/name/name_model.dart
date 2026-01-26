import 'package:isar_community/isar.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:people_randomizer/features/person/domain/entities/name_entity.dart';

part 'name_model.g.dart';

@Embedded()
@JsonSerializable()
class NameModel extends NameEntity {
  @override
  final String title;

  @override
  final String first;

  @override
  final String last;

  NameModel({this.title = '', this.first = '', this.last = ''})
    : super(title: title, first: first, last: last);

  factory NameModel.fromJson(Map<String, dynamic> json) =>
      _$NameModelFromJson(json);

  Map<String, dynamic> toJson() => _$NameModelToJson(this);

  factory NameModel.fromEntity(NameEntity entity) =>
      NameModel(title: entity.title, first: entity.first, last: entity.last);
}
