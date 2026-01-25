class DobEntity {
  final String date;
  final int age;

  const DobEntity({
    required this.date,
    required this.age,
  });

  factory DobEntity.fake() => const DobEntity(
    date: '1990-05-15T08:30:00.000Z',
    age: 34,
  );
}
