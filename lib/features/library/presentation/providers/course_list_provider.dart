import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skill_pilot/main.dart';
import '../../data/datasources/local/course_local_datasource.dart';
import '../../data/repositories/course_repository_impl.dart';
import '../../domain/entities/course.dart';
import '../../domain/usecases/get_courses_usecase.dart';

// ---------- 1. 数据层 Provider ----------
final courseLocalDatasourceProvider = Provider<CourseLocalDatasource>((ref) {
  return CourseLocalDatasource(database);
});

final courseRepositoryProvider = Provider<CourseRepositoryImpl>((ref) {
  return CourseRepositoryImpl(ref.watch(courseLocalDatasourceProvider));
});

// ---------- 2. 领域层 Provider ----------
final getCoursesUsecaseProvider = Provider<GetCoursesUsecase>((ref) {
  return GetCoursesUsecase(ref.watch(courseRepositoryProvider));
});

// ---------- 3. 表现层 State ----------
class CourseListState {
  final AsyncValue<List<Course>> courses;
  final int? selectedFilter;

  const CourseListState({
    required this.courses,
    this.selectedFilter,
  });

  CourseListState copyWith({
    AsyncValue<List<Course>>? courses,
    int? selectedFilter,
  }) {
    return CourseListState(
      courses: courses ?? this.courses,
      selectedFilter: selectedFilter ?? this.selectedFilter,
    );
  }
}

// ---------- 4. 表现层 Notifier ----------
class CourseListNotifier extends AutoDisposeNotifier<CourseListState> {
  @override
  CourseListState build() {
    _loadCourses();
    return const CourseListState(
      courses: AsyncValue.loading(),
    );
  }

  Future<void> _loadCourses() async {
    state = state.copyWith(courses: const AsyncValue.loading());
    try {
      final stream = ref.watch(getCoursesUsecaseProvider)();
      await for (final courses in stream) {
        state = state.copyWith(courses: AsyncValue.data(courses));
      }
    } catch (e, stackTrace) {
      state = state.copyWith(
        courses: AsyncValue.error(e, stackTrace),
      );
    }
  }

  void setFilter(int filter) {
    state = state.copyWith(selectedFilter: filter);
  }

  Future<void> refresh() async {
    await _loadCourses();
  }
}

// ---------- 5. Provider 定义 ----------
final courseListProvider =
    AutoDisposeNotifierProvider<CourseListNotifier, CourseListState>(
  CourseListNotifier.new,
);
