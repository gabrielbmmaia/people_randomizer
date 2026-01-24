class IdEntity {
  final String name;
  final String? value;

  const IdEntity({
    required this.name,
    this.value,
  });

  factory IdEntity.fake() => const IdEntity(
    name: 'SSN',
    value: '123-45-6789',
  );
}
