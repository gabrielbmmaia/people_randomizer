import 'package:isar_community/isar.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:people_randomizer/features/person/domain/entities/login_entity.dart';

part 'login_model.g.dart';

@Embedded()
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

  LoginModel({
    this.uuid = '',
    this.username = '',
    this.password = '',
    this.salt = '',
    this.md5 = '',
    this.sha1 = '',
    this.sha256 = '',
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

  factory LoginModel.fromEntity(LoginEntity entity) => LoginModel(
    uuid: entity.uuid,
    username: entity.username,
    password: entity.password,
    salt: entity.salt,
    md5: entity.md5,
    sha1: entity.sha1,
    sha256: entity.sha256,
  );
}
