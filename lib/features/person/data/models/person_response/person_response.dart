import 'package:json_annotation/json_annotation.dart';
import 'package:people_randomizer/features/person/data/models/person/person_model.dart';

part 'person_response.g.dart';

@JsonSerializable(explicitToJson: true)
class PersonResponse {
  final List<PersonModel> results;

  const PersonResponse({required this.results});

  factory PersonResponse.fromJson(Map<String, dynamic> json) =>
      _$PersonResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PersonResponseToJson(this);
}
