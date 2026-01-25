class CoordinatesEntity {
  final String latitude;
  final String longitude;

  const CoordinatesEntity({
    required this.latitude,
    required this.longitude,
  });

  factory CoordinatesEntity.fake() => const CoordinatesEntity(
    latitude: '40.7128',
    longitude: '-74.0060',
  );
}
