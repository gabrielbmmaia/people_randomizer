import 'package:json_annotation/json_annotation.dart';
import 'package:people_randomizer/features/person/domain/entities/name_entity.dart';

part 'name_model.g.dart';

@JsonSerializable()
class NameModel extends NameEntity {
  @override
  final String title;
  
  @override
  final String first;
  
  @override
  final String last;

  const NameModel({
    required this.title,
    required this.first,
    required this.last,
  }) : super(title: title, first: first, last: last);

  factory NameModel.fromJson(Map<String, dynamic> json) =>
      _$NameModelFromJson(json);

  Map<String, dynamic> toJson() => _$NameModelToJson(this);
}
