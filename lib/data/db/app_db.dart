
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:skill_pilot/data/db/tables/chapters.dart';
import 'package:skill_pilot/data/db/tables/courses.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'daos/courses_dao.dart';

part 'app_db.g.dart';

@DriftDatabase(
  tables: [Courses,Chapters],
  daos: [CoursesDao]
)
class AppDb extends _$AppDb {
  // AppDb(super.e);
  AppDb() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  // TODO: implement migration
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async => m.createAll(),
    onUpgrade: (m, from, to) async {
      //示例：未来 schemaVersion = 2 时在这里处理
    }
  );
}

// LazyDatabase _openConnection() {
//   return LazyDatabase(() async {
//     final dir = await getApplicationDocumentsDirectory();
//     final file = File(p.join(dir.path, 'skillpilot.sqlite'));
//     return NativeDatabase(file);
//   });
// }

QueryExecutor _openConnection() {
  return driftDatabase(name: 'skillpilot.sqlite');
}