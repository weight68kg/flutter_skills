import '../entities/course.dart';

abstract class CourseRepository {
  Stream<List<Course>> watchAllCourses();
  Future<List<Course>> getAllCourses();
  Future<Course> createCourse({
    required String title,
    String? description,
  });
  Future<void> deleteCourse(int id);
}
