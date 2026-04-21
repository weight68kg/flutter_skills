import '../entities/course.dart';
import '../repositories/course_repository.dart';

class CreateCourseUsecase {
  final CourseRepository repository;

  CreateCourseUsecase(this.repository);

  Future<Course> call({
    required String title,
    String? description,
  }) async {
    if (title.trim().isEmpty) {
      throw ArgumentError('标题不能为空');
    }
    return repository.createCourse(
      title: title.trim(),
      description: description?.trim(),
    );
  }
}
