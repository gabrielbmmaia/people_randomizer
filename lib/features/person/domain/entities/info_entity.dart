class InfoEntity {
  final String seed;
  final int results;
  final int page;
  final String version;

  const InfoEntity({
    required this.seed,
    required this.results,
    required this.page,
    required this.version,
  });

  factory InfoEntity.fake() => const InfoEntity(
    seed: 'abc123def456',
    results: 1,
    page: 1,
    version: '1.4',
  );
}
