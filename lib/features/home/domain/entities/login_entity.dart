class LoginEntity {
  final String uuid;
  final String username;
  final String password;
  final String salt;
  final String md5;
  final String sha1;
  final String sha256;

  const LoginEntity({
    required this.uuid,
    required this.username,
    required this.password,
    required this.salt,
    required this.md5,
    required this.sha1,
    required this.sha256,
  });

  factory LoginEntity.fake() => const LoginEntity(
    uuid: '550e8400-e29b-41d4-a716-446655440000',
    username: 'johndoe123',
    password: 'password123',
    salt: 'abc123salt',
    md5: '5f4dcc3b5aa765d61d8327deb882cf99',
    sha1: '5baa61e4c9b93f3f0682250b6cf8331b7ee68fd8',
    sha256: '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8',
  );
}
