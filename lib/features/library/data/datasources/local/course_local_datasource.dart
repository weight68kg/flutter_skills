import 'package:drift/drift.dart';
import 'package:skill_pilot/data/db/app_db.dart';
import 'package:skill_pilot/data/db/tables/courses.dart';

class CourseLocalDatasource {
  final AppDb db;

  CourseLocalDatasource(this.db);

  Stream<List<Course>> watchAll() => db.coursesDao.watchAll();

  Future<List<Course>> getAll() => db.coursesDao.getAll();

  Future<int> createCourse(CoursesCompanion companion) =>
      db.coursesDao.insertCourses(companion);

  Future<void> deleteCourse(int id) => db.coursesDao.deleteCourse(id);
}
