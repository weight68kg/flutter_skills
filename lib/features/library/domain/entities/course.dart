class Course {
  final int id;
  final String title;
  final String? description;
  final DateTime createdAt;
  final int updatedAt;

  const Course({
    required this.id,
    required this.title,
    this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get hasDescription => description != null && description!.isNotEmpty;
}
