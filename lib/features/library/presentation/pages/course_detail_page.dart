import 'package:flutter/material.dart';
import 'package:skill_pilot/data/db/app_db.dart';
import 'package:skill_pilot/data/db/tables/chapters.dart';
import 'package:skill_pilot/route/route_paths.dart';
import 'package:skill_pilot/route/shifou_router.dart';
import 'package:skill_pilot/shared/widgets/core_toolbar.dart';

class CourseDetailPage extends StatelessWidget {
  final String courseId;
  final List<Chapter> chapters = List.generate(
    20,
    (i) => Chapter(
      id: 0,
      courseId: 0,
      title: "初始条目 $i",
      orderIndex: 0,
      isDone: false,
      createdAt: 0,
      updatedAt: 0,
    ),
  );

  CourseDetailPage({super.key, required this.courseId});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
                title: const Text('Course'),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.star_border),
                    onPressed: () {},
                  ),
                ],
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '（暂无简介）',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: const LinearProgressIndicator(value: 0.9),
                      ),
                      const SizedBox(height: 8),
                      const Text('90% 已完成'),
                      const Divider(height: 24),
                      Text(
                        '目录',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: _MyDelegate(
                  child: Container(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    child: const TabBar(
                      labelColor: Colors.blue,
                      unselectedLabelColor: Colors.grey,
                      tabs: [
                        Tab(text: '目录'),
                        Tab(text: '笔记'),
                        Tab(text: '资源'),
                      ],
                    ),
                  ),
                ),
              ),
              SliverFillRemaining(
                child: TabBarView(
                  children: [
                    _buildSubList(chapters),
                    _buildSubList(chapters),
                    _buildSubList(chapters),
                  ],
                ),
              ),
            ],
          ),
        ),
        appBar: CoreToolbar(title: "测试"),
      ),
    );
  }

  Widget _buildSubList(List<Chapter> chapters) {
    return ListView.builder(
      itemCount: chapters.length,
      itemBuilder: (context, i) {
        return ContentsPage(item: chapters[i]);
      },
    );
  }
}

class ContentsPage extends StatelessWidget {
  final Chapter item;

  const ContentsPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(
        value: false,
        onChanged: (v) {},
      ),
      title: const Text("ch.title"),
      subtitle: Text('排序：${item.title}'),
      trailing: PopupMenuButton<String>(
        onSelected: (key) {
          if (key == 'edit') {
          } else if (key == 'delete') {}
        },
        itemBuilder: (_) => const [
          PopupMenuItem(value: 'edit', child: Text('编辑')),
          PopupMenuItem(value: 'delete', child: Text('删除')),
        ],
      ),
      onTap: () {
        ShifouRouter.push(context, RoutePaths.chapterPage);
      },
    );
  }
}

class _MyDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;

  _MyDelegate({required this.child});

  @override
  Widget build(context, double shrinkOffset, bool overlapsContent) => child;

  @override
  double get maxExtent => 48;

  @override
  double get minExtent => 48;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      false;
}
