import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NavigationBarApp extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const NavigationBarApp({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: NavigationExample(navigationShell: navigationShell,));
  }
}

class NavigationExample extends StatefulWidget {
  final StatefulNavigationShell navigationShell;
  const NavigationExample({super.key, required this.navigationShell});

  @override
  State<StatefulWidget> createState() => _NavigationExaampleState();
}

class _NavigationExaampleState extends State<NavigationExample> {
  int currentPageIndex = 0;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        //选中下标
        selectedIndex: currentPageIndex,
        onDestinationSelected: (int index) {
          // 使用 navigationShell.goBranch 切换分支
          // initialLocation: true 表示如果点击当前已选中的 Tab，则回到该分支的初始页面
          widget.navigationShell.goBranch(index, initialLocation: index ==  widget.navigationShell.currentIndex);
        },
        // onDestinationSelected: (int index) {
        //   setState(() {
        //     currentPageIndex = index;
        //   });
        // },
        destinations: const <Widget>[
          NavigationDestination(
            selectedIcon: Icon(Icons.home),
            icon: Icon(Icons.dashboard),
            label: '仪表盘',
          ),
          NavigationDestination(
            icon: Badge(child: Icon(Icons.class_)),
            label: '学习课',
          ),
          NavigationDestination(
            icon: Badge(label: Text('2'), child: Icon(Icons.next_plan)),
            label: '计划',
          ),
          NavigationDestination(
            icon: Badge(label: Text('2'), child: Icon(Icons.earbuds)),
            label: '复习',
          ),
          NavigationDestination(
            icon: Badge(label: Text('99'), child: Icon(Icons.person)),
            label: '我的',
          ),
        ],
      ),
      body: widget.navigationShell,
      // body: <Widget>[
      //   // Card(
      //   //   shadowColor: Colors.transparent,
      //   //   margin: const EdgeInsets.all(8.0),
      //   //   child: SizedBox.expand(child: Center(child: )),
      //   // ),
      //   DashBoardPage(),
      //   CoursePage(),
      //   PlanPage(),
      //   SrsPage(),
      //   ProfilePage(),
      // ][currentPageIndex],
    );
  }
}
