import 'package:drift/drift.dart';
import 'package:skill_pilot/data/db/app_db.dart';
import 'package:skill_pilot/data/db/tables/courses.dart';

part 'courses_dao.g.dart';



@DriftAccessor(tables: [Courses])
class CoursesDao extends DatabaseAccessor<AppDb>  with _$CoursesDaoMixin{
  CoursesDao(super.attachedDatabase);

  Future<List<Course>> getAll() => select(courses).get();

  Stream<List<Course>> watchAll() => select(courses).watch();

  Future<int> insertCourses(CoursesCompanion course) => into(courses).insert(course);

  Future deleteCourse(int id) => (delete(courses)..where((u) => u.id.equals(id))).go();

}