import 'package:drift/drift.dart';

import 'courses.dart';
class Chapters extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get courseId =>
      integer().references(Courses, #id)();
  TextColumn get title => text()();
  IntColumn get orderIndex => integer()();

  // ✅ 新增：完成状态
  BoolColumn get isDone => boolean().withDefault(const Constant(false))();

  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY(course_id) REFERENCES courses(id) ON DELETE CASCADE'
  ];
}

