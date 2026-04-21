import '../entities/course.dart';
import '../repositories/course_repository.dart';

class GetCoursesUsecase {
  final CourseRepository repository;

  GetCoursesUsecase(this.repository);

  Stream<List<Course>> call() {
    return repository.watchAllCourses();
  }
}
