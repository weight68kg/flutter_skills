import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

const String TAG = "DashBoardPage";

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<StatefulWidget> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late List<Widget> items;
  double _size = 50.0;

  @override
  Widget build(BuildContext context) {
    debugPrint('${TAG}⚡ [build] - 组件初始化');
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Layer 实验：RepaintBoundary')),
      body: Stack(
        children: [
          // 1. 极其沉重的背景层
          // 暂时注释掉 RepaintBoundary 看看控制台，再取消注释对比
          RepaintBoundary(
            child: CustomPaint(
              painter: HeavyPainter(),
              size: Size.infinite,
            ),
          ),

          // 2. 一个频繁变动的操作层
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: _size,
                  height: _size,
                  color: Colors.red,
                ),
                Slider(
                  value: _size,
                  min: 50,
                  max: 200,
                  onChanged: (v) => setState(() => _size = v),
                ),
                const Text('拖动滑动条，观察控制台日志'),
              ],
            ),
          ),
        ],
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
  void didUpdateWidget(covariant ProfilePage oldWidget) {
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

// 一个故意写得很慢的画笔
class HeavyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // 每次绘制都会打印，用来监控是否发生了重绘
    debugPrint("🎨 警告：正在重新绘制极其沉重的背景！");

    final paint = Paint()..color = Colors.blue.withOpacity(0.1);
    for (int i = 0; i < 5000; i++) {
      canvas.drawCircle(
        Offset(i % 100 * 10.0, i / 100 * 10.0),
        5,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}