import 'package:drift/drift.dart';
import 'package:skill_pilot/data/db/app_db.dart';
import 'package:skill_pilot/data/db/tables/courses.dart';
import '../../domain/entities/course.dart' as domain;
import '../../domain/repositories/course_repository.dart';
import '../datasources/local/course_local_datasource.dart';

class CourseRepositoryImpl implements CourseRepository {
  final CourseLocalDatasource datasource;

  CourseRepositoryImpl(this.datasource);

  @override
  Stream<List<domain.Course>> watchAllCourses() {
    return datasource.watchAll().map((courses) => courses.map(_toDomain).toList());
  }

  @override
  Future<List<domain.Course>> getAllCourses() async {
    final courses = await datasource.getAll();
    return courses.map(_toDomain).toList();
  }

  @override
  Future<domain.Course> createCourse({
    required String title,
    String? description,
  }) async {
    final id = await datasource.createCourse(
      CoursesCompanion.insert(
        title: title,
        createdAt: Value(DateTime.now()),
        updatedAt: 0,
      ),
    );
    final all = await getAllCourses();
    return all.firstWhere((c) => c.id == id);
  }

  @override
  Future<void> deleteCourse(int id) => datasource.deleteCourse(id);

  domain.Course _toDomain(Course course) {
    return domain.Course(
      id: course.id,
      title: course.title,
      description: course.description,
      createdAt: course.createdAt,
      updatedAt: course.updatedAt,
    );
  }
}
