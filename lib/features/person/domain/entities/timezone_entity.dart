class TimezoneEntity {
  final String offset;
  final String description;

  const TimezoneEntity({
    required this.offset,
    required this.description,
  });

  factory TimezoneEntity.fake() => const TimezoneEntity(
    offset: '-5:00',
    description: 'Eastern Standard Time (EST)',
  );
}
