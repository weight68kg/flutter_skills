import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:skill_pilot/features/dashboard/dashboard_page.dart';
import 'package:skill_pilot/features/library/presentation/pages/chapter_page.dart';
import 'package:skill_pilot/features/library/presentation/pages/course_detail_page.dart';
import 'package:skill_pilot/features/library/presentation/pages/course_page.dart';
import 'package:skill_pilot/features/plan/plan_page.dart';
import 'package:skill_pilot/features/srs/srs_page.dart';
import 'package:skill_pilot/route/route_paths.dart';

import '../main/navigation_bar_app.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorHomeKey = GlobalKey<NavigatorState>(debugLabel: 'home');
final _shellNavigatorSettingsKey = GlobalKey<NavigatorState>(
  debugLabel: 'settings',
);

final GoRouter appRouter = GoRouter(
  initialLocation: '/dashboard',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return NavigationBarApp(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          navigatorKey: _shellNavigatorHomeKey,
          routes: [
            GoRoute(
              path: '/dashboard',
              builder: (context, state) => const DashBoardPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _shellNavigatorSettingsKey,
          routes: [
            GoRoute(
              path: RoutePaths.course,
              builder: (context, state) => const CoursePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutePaths.plan,
              builder: (context, state) => const PlanPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutePaths.srs,
              builder: (context, state) => const SrsPage(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: RoutePaths.courseDetail,
      builder: (context, state) => CourseDetailPage(courseId: ''),
    ),
    GoRoute(
      path: RoutePaths.chapterPage,
      builder: (context, state) => const ChapterPage(),
    ),
  ],
);
