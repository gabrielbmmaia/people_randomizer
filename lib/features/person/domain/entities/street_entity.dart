class StreetEntity {
  final int number;
  final String name;

  const StreetEntity({
    required this.number,
    required this.name,
  });

  factory StreetEntity.fake() => const StreetEntity(
    number: 1234,
    name: 'Main Street',
  );
}
