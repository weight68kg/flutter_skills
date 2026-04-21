import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skill_pilot/features/library/presentation/widgets/course_create_sheet.dart';
import 'package:skill_pilot/route/route_paths.dart';
import 'package:skill_pilot/route/shifou_router.dart';
import 'package:skill_pilot/shared/widgets/core_toolbar.dart';

import '../../domain/entities/course.dart';
import '../providers/course_list_provider.dart';

class CoursePage extends ConsumerWidget {
  const CoursePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: CoreToolbar(
        title: 'SkillPilot',
        canBack: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          PopupMenuButton<String>(
            onSelected: (value) {},
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'settings', child: Text('设置')),
              const PopupMenuItem(value: 'about', child: Text('关于')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: const Color(0xFF1E88E5),
            child: Row(
              children: [
                const MyTopTabHeader(),
                const Spacer(),
                TextButton.icon(
                  iconAlignment: IconAlignment.end,
                  onPressed: () {},
                  icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
                  label: const Text(
                    "排序：最新",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
          Container(
            color: Colors.grey,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.all(10),
                        child: TextField(
                          decoration: InputDecoration(
                            labelStyle: const TextStyle(
                                color: Colors.black, fontSize: 18),
                            hint: const Text(
                              "搜索课程或笔记...",
                              style:
                                  TextStyle(color: Colors.grey, fontSize: 18),
                            ),
                            prefixIcon: const Icon(Icons.search),
                            filled: true,
                            fillColor: Colors.white,
                            border: const OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12.0)),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
                  child: const ChoiceChipExpert(),
                ),
              ],
            ),
          ),
          const Expanded(child: CourseList()),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openCreateCourseSheet(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _openCreateCourseSheet(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => const CourseCreateSheet(),
    );
  }
}

class CourseList extends ConsumerWidget {
  const CourseList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(courseListProvider);

    return state.courses.when(
      data: (courses) => RefreshIndicator(
        onRefresh: () => ref.read(courseListProvider.notifier).refresh(),
        child: ListView.separated(
          separatorBuilder: (context, index) => const Divider(
            height: 16,
            thickness: 1,
            color: Colors.transparent,
            indent: 16,
            endIndent: 16,
          ),
          itemCount: courses.length,
          itemBuilder: (context, index) {
            return _CourseItem(item: courses[index]);
          },
        ),
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('加载失败: $error'),
            ElevatedButton(
              onPressed: () => ref.read(courseListProvider.notifier).refresh(),
              child: const Text('重试'),
            ),
          ],
        ),
      ),
    );
  }
}

class _CourseItem extends StatelessWidget {
  final Course item;

  const _CourseItem({required this.item});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: Color(0xFFDFDFDF)),
                  left: BorderSide(color: Color(0xFFDFDFDF)),
                  right: BorderSide(color: Color(0xFF7F7F7F)),
                  bottom: BorderSide(color: Color(0xFF7F7F7F)),
                ),
              ),
              child: const Icon(Icons.add),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      color: Color(0xFF000000),
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.hasDescription ? item.description! : "暂无简介",
                    style: const TextStyle(color: Color(0xFF7F7F7F), fontSize: 13),
                  ),
                  const SizedBox(height: 4),
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "8章节",
                        style: TextStyle(
                          color: Color(0xFF000000),
                          fontSize: 13,
                        ),
                      ),
                      Text(
                        "·",
                        style: TextStyle(
                          color: Color(0xFF000000),
                          fontSize: 13,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          "20%已完成",
                          style: TextStyle(
                            color: Color(0xFF000000),
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: LinearProgressIndicator(
                          value: 0.5,
                          backgroundColor: Colors.grey[200],
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            Colors.blue,
                          ),
                          minHeight: 5,
                          borderRadius: BorderRadiusGeometry.circular(15),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      onTap: () {
        ShifouRouter.push(context, RoutePaths.courseDetail);
      },
    );
  }
}

class MyTopTabHeader extends StatefulWidget {
  const MyTopTabHeader({super.key});

  @override
  State<MyTopTabHeader> createState() => _MyTopTabHeaderState();
}

class _MyTopTabHeaderState extends State<MyTopTabHeader> {
  int _activeMenuIndex = 0;
  final List<String> _menus = ["全部", "收藏", "标签"];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF1E88E5),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: _menus.asMap().entries.map((entry) {
          int index = entry.key;
          String label = entry.value;
          bool isSelected = _activeMenuIndex == index;

          return GestureDetector(
            onTap: () => setState(() => _activeMenuIndex = index),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              margin: const EdgeInsets.only(right: 16),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: isSelected ? Colors.white : Colors.transparent,
                    width: 3,
                  ),
                ),
              ),
              child: Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.white70,
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class ChoiceChipExpert extends StatefulWidget {
  const ChoiceChipExpert({super.key});

  @override
  State<ChoiceChipExpert> createState() => _ChoiceChipExpertState();
}

class _ChoiceChipExpertState extends State<ChoiceChipExpert> {
  int? _value = 0;

  @override
  Widget build(BuildContext context) {
    final List<String> options = ["Flutter", "Dart", "UI设计", "数据库", "+更多"];

    return Row(
      children: options.asMap().entries.map((entry) {
        int index = entry.key;
        String label = entry.value;
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: ChoiceChip(
              label: Text(options[index]),
              selected: _value == index,
              onSelected: (bool selected) {
                setState(() {
                  _value = selected ? index : null;
                });
              },
              labelStyle: TextStyle(
                color: _value == index ? Colors.white : Colors.blueGrey,
                fontWeight: _value == index
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
              selectedColor: Colors.blueAccent,
              disabledColor: Colors.grey[200],
              backgroundColor: Colors.grey[100],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              side: BorderSide(
                color: _value == index ? Colors.blueAccent : Colors.grey[300]!,
                width: 1.0,
              ),
              pressElevation: 4.0,
              elevation: _value == index ? 2.0 : 0,
              shadowColor: Colors.blue.withOpacity(0.3),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              labelPadding: const EdgeInsets.symmetric(horizontal: 4),
              visualDensity: VisualDensity.compact,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              showCheckmark: false,
            ),
          ),
        );
      }).toList(),
    );
  }
}
