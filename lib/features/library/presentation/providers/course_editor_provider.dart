import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/course.dart';
import '../../domain/usecases/create_course_usecase.dart';
import 'course_list_provider.dart';

// ---------- 1. 领域层 Provider ----------
final createCourseUsecaseProvider = Provider<CreateCourseUsecase>((ref) {
  return CreateCourseUsecase(ref.watch(courseRepositoryProvider));
});

// ---------- 2. 表现层 State ----------
class CourseEditorState {
  final String title;
  final String description;
  final bool isSubmitting;
  final String? error;

  const CourseEditorState({
    this.title = '',
    this.description = '',
    this.isSubmitting = false,
    this.error,
  });

  CourseEditorState copyWith({
    String? title,
    String? description,
    bool? isSubmitting,
    String? error,
  }) {
    return CourseEditorState(
      title: title ?? this.title,
      description: description ?? this.description,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      error: error ?? this.error,
    );
  }
}

// ---------- 3. 表现层 Notifier ----------
class CourseEditorNotifier extends AutoDisposeNotifier<CourseEditorState> {
  @override
  CourseEditorState build() => const CourseEditorState();

  void setTitle(String title) => state = state.copyWith(
        title: title,
        error: null,
      );

  void setDescription(String description) => state = state.copyWith(
        description: description,
        error: null,
      );

  Future<bool> submit() async {
    if (state.title.trim().isEmpty) {
      state = state.copyWith(error: '标题不能为空');
      return false;
    }

    state = state.copyWith(isSubmitting: true, error: null);

    try {
      await ref.watch(createCourseUsecaseProvider)(
        title: state.title,
        description: state.description.isEmpty ? null : state.description,
      );
      state = state.copyWith(isSubmitting: false);
      return true;
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        error: '创建失败：$e',
      );
      return false;
    }
  }

  void reset() {
    state = const CourseEditorState();
  }
}

// ---------- 4. Provider 定义 ----------
final courseEditorProvider =
    AutoDisposeNotifierProvider<CourseEditorNotifier, CourseEditorState>(
  CourseEditorNotifier.new,
);
