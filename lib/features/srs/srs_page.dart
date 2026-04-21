import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

const String TAG = "DashBoardPage";

class SrsPage extends StatefulWidget {
  const SrsPage({super.key});

  @override
  State<StatefulWidget> createState() => _SrsPageState();
}

class _SrsPageState extends State<SrsPage> {
  late List<Widget> items;

  @override
  Widget build(BuildContext context) {
    debugPrint('${TAG}⚡ [build] - 组件初始化');
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // 1. 华丽的头部：支持拉伸、收缩、吸顶
          SliverAppBar(
            expandedHeight: 200.0,
            floating: false,
            pinned: true, // 关键：滚动到顶部时是否固定
            flexibleSpace: FlexibleSpaceBar(
              title: const Text("我的工具 App"),
              background: Image.network("...", fit: BoxFit.cover),
            ),
          ),

          // 2. 这里的内容会像普通的 Grid 一样排列
          SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
            delegate: SliverChildBuilderDelegate(
                  (context, index) => Card(child: Center(child: Text("功能 $index"))),
              childCount: 4,
            ),
          ),

          // 3. 这里的列表会接着 Grid 往下排，共用一个滚动条
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) => ListTile(title: Text("列表项 $index")),
              childCount: 20,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            // 交换顺序
            items.insert(1, items.removeAt(0));
          });
        },
        child: Icon(Icons.swap_horiz),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    debugPrint('${TAG}⚡ [InitState] - 组件初始化');
    // 初始化两个不带 Key 的色块（你可以试着加上 ValueKey(1) 和 ValueKey(2)）
    items = [
      StatfulColorBlock(key: ValueKey(1)),
      StatfulColorBlock(key: ValueKey(2)),
    ];
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    debugPrint('${TAG}🔗 [DidChangeDependencies] - 依赖变化   组件在树中吗？ $mounted');
  }

  @override
  void didUpdateWidget(covariant SrsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    debugPrint(
      '${TAG}🔗 [didUpdateWidget] - 父参数变了但 state 复用；对比 oldWidget 做差量更新',
    );
  }

  @override
  void deactivate() {
    super.deactivate();
    debugPrint('${TAG}🗑️ [deactivate] - 内存释放');
  }

  @override
  void dispose() {
    debugPrint('${TAG}🗑️ [Dispose] - 内存释放');
    super.dispose();
  }
}

class StatfulColorBlock extends StatefulWidget {
  const StatfulColorBlock({super.key});

  // 注意：这里没写 Key
  @override
  _StatfulColorBlockState createState() => _StatfulColorBlockState();
}

class _StatfulColorBlockState extends State<StatfulColorBlock> {
  late Color myColor;

  @override
  void initState() {
    super.initState();
    // 只有在 initState 时生成一次随机色
    myColor = Color.fromRGBO(
      Random().nextInt(256),
      Random().nextInt(256),
      Random().nextInt(256),
      1.0,
    );
    debugPrint("🎨 [InitState] 生成了新颜色");
  }

  @override
  Widget build(BuildContext context) {
    return Container(width: 100, height: 100, color: myColor);
  }
}
