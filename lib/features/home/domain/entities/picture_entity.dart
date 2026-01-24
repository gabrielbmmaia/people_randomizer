class PictureEntity {
  final String large;
  final String medium;
  final String thumbnail;

  const PictureEntity({
    required this.large,
    required this.medium,
    required this.thumbnail,
  });

  factory PictureEntity.fake() => const PictureEntity(
    large: 'https://randomuser.me/api/portraits/men/75.jpg',
    medium: 'https://randomuser.me/api/portraits/med/men/75.jpg',
    thumbnail: 'https://randomuser.me/api/portraits/thumb/men/75.jpg',
  );
}
