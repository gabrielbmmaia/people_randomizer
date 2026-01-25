class NameEntity {
  final String title;
  final String first;
  final String last;

  const NameEntity({
    required this.title,
    required this.first,
    required this.last,
  });

  factory NameEntity.fake() =>
      const NameEntity(title: 'Mr', first: 'John', last: 'Doe');

  String get fullName => '$title $first $last';
}
