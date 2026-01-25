import 'package:json_annotation/json_annotation.dart';
import 'package:people_randomizer/features/person/domain/entities/picture_entity.dart';

part 'picture_model.g.dart';

@JsonSerializable()
class PictureModel extends PictureEntity {
  @override
  final String large;
  
  @override
  final String medium;
  
  @override
  final String thumbnail;

  const PictureModel({
    required this.large,
    required this.medium,
    required this.thumbnail,
  }) : super(large: large, medium: medium, thumbnail: thumbnail);

  factory PictureModel.fromJson(Map<String, dynamic> json) =>
      _$PictureModelFromJson(json);

  Map<String, dynamic> toJson() => _$PictureModelToJson(this);
}
