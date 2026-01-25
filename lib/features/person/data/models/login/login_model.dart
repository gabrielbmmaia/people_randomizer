import 'package:json_annotation/json_annotation.dart';
import 'package:people_randomizer/features/person/domain/entities/login_entity.dart';

part 'login_model.g.dart';

@JsonSerializable()
class LoginModel extends LoginEntity {
  @override
  final String uuid;
  
  @override
  final String username;
  
  @override
  final String password;
  
  @override
  final String salt;
  
  @override
  final String md5;
  
  @override
  final String sha1;
  
  @override
  final String sha256;

  const LoginModel({
    required this.uuid,
    required this.username,
    required this.password,
    required this.salt,
    required this.md5,
    required this.sha1,
    required this.sha256,
  }) : super(
    uuid: uuid,
    username: username,
    password: password,
    salt: salt,
    md5: md5,
    sha1: sha1,
    sha256: sha256,
  );

  factory LoginModel.fromJson(Map<String, dynamic> json) =>
      _$LoginModelFromJson(json);

  Map<String, dynamic> toJson() => _$LoginModelToJson(this);
}
