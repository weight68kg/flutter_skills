// 封装统一API
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'router_config.dart';

class ShifouRouter {
  static final router = appRouter;

  /// 初始化，通常在 MaterialApp.router 中使用
  static GoRouter get config => router;
  static Future<void> push(
      BuildContext context,
      String path, {
        Map<String, String>? pathParams,
        Map<String, dynamic>? queryParams,
        Map<String, dynamic>? extra,
      }) async {
    final resolvedPath = _resolvePath(path, pathParams, queryParams);
    print("resolvedPath: " +resolvedPath);
    print("extra: " +extra.toString());
    // 历史堆栈式跳转
    router.push(resolvedPath, extra: extra);
  }

  /// 替换页面
  static void replace(
    BuildContext context,
    String path, {
        Map<String, String>? pathParams,
        Map<String, dynamic>? queryParams,
        Map<String, dynamic>? extra,
      }) {
    final resolvedPath = _resolvePath(path, pathParams, queryParams);
    router.replace(resolvedPath, extra: extra);
  }

  /// 跳转主页
  static void goHome(BuildContext context) {
    // 替换当前页面（不保留历史）
    router.go('/');
  }

  /// 返回上一页
  static void back(BuildContext context) {
    if (router.canPop()) {
      router.pop();
    }
  }

  /// ---------------------------
  /// 自动构建完整路径
  /// ---------------------------
  static String _resolvePath(
    String path,
    Map<String, String>? pathParams,
    Map<String, dynamic>? queryParams,
  ) {
    var result = path;
    // 替换路径参数
    pathParams?.forEach((key, value) {
      result = result.replaceAll(':$key', value);
    });
    // 拼接查询参数
    if (queryParams != null && queryParams.isNotEmpty) {
      final query = queryParams.entries
          .map((e) => '${e.key}=${Uri.encodeComponent(e.value.toString())}')
          .join('&');
      result = '$result?$query';
    }
    return result;
  }
}
