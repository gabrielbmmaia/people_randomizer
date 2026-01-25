import 'package:json_annotation/json_annotation.dart';
import 'package:people_randomizer/features/person/domain/entities/timezone_entity.dart';

part 'timezone_model.g.dart';

@JsonSerializable()
class TimezoneModel extends TimezoneEntity {
  @override
  final String offset;
  
  @override
  final String description;

  const TimezoneModel({
    required this.offset,
    required this.description,
  }) : super(offset: offset, description: description);

  factory TimezoneModel.fromJson(Map<String, dynamic> json) =>
      _$TimezoneModelFromJson(json);

  Map<String, dynamic> toJson() => _$TimezoneModelToJson(this);
}
