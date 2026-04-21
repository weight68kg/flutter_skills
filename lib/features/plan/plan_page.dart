import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

const String TAG = "PlanPage";

class PlanPage extends StatefulWidget {
  const PlanPage({super.key});

  @override
  State<StatefulWidget> createState() => _PlanPageState();

}

class _PlanPageState extends State<PlanPage> {
// 1. 定义一个针对特定 State 的 GlobalKey
  final GlobalKey<CounterWidgetState> _counterKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    debugPrint('${TAG}⚡ [build] - 组件初始化');
    final ThemeData theme = Theme.of(context);
    return NestedScrollExample();
  }

  @override
  void initState() {
    super.initState();
    debugPrint('${TAG}⚡ [InitState] - 组件初始化');
  }

  @override
  void didUpdateWidget(covariant PlanPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    debugPrint(
        '${TAG}🔗 [didUpdateWidget] - 父参数变了但 state 复用；对比 oldWidget 做差量更新');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    debugPrint(
        '${TAG}🔗 [DidChangeDependencies] - 依赖变化    组件在树中吗？ $mounted');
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

class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key}); // 必须接收 key

  @override
  CounterWidgetState createState() => CounterWidgetState();
}

class CounterWidgetState extends State<CounterWidget> {
  int count = 0;

  // 公开方法，供外部调用
  void increment() {
    setState(() {
      count++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Text('当前数字: $count', style: const TextStyle(fontSize: 30));
  }
}






class NestedScrollExample extends StatelessWidget {
  const NestedScrollExample({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. 必须包裹 DefaultTabController 来管理 Tab 索引
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        // 使用 NestedScrollView 实现内外联动
        body: NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              // 2. 覆盖吸收器：将头部的滚动偏移量传递给 body
              SliverOverlapAbsorber(
                handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
                sliver: SliverAppBar(
                  title: const Text('联动工具箱'),
                  pinned: true, // 吸顶
                  expandedHeight: 200.0, // 展开高度
                  forceElevated: innerBoxIsScrolled, // 内部滚动时显示阴影
                  flexibleSpace: FlexibleSpaceBar(
                    background: Image.network(
                      'https://picsum.photos/800/400?random=1',
                      fit: BoxFit.cover,
                    ),
                  ),
                  // 3. 吸顶的 TabBar
                  bottom: const TabBar(
                    tabs: [
                      Tab(text: "常用"),
                      Tab(text: "全部"),
                      Tab(text: "设置"),
                    ],
                  ),
                ),
              ),
            ];
          },
          // 4. 内容区域
          body: const TabBarView(
            children: [
              CustomSubList(tabKey: '常用'),
              CustomSubList(tabKey: '全部'),
              CustomSubList(tabKey: '设置'),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomSubList extends StatelessWidget {
  final String tabKey;
  const CustomSubList({super.key, required this.tabKey});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (BuildContext context) {
        // 5. 内部必须也是 CustomScrollView 才能完美联动
        return CustomScrollView(
          key: PageStorageKey<String>(tabKey), // 保持页面滚动状态
          slivers: <Widget>[
            // 6. 覆盖注入器：占据头部 SliverAppBar 留下的空间
            // 如果不加这个，列表的第一行会被吸顶的 AppBar 挡住
            SliverOverlapInjector(
              handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(8.0),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) => ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.build)),
                    title: Text('$tabKey 列表项 $index'),
                    subtitle: const Text('滑动我会带动头部折叠'),
                  ),
                  childCount: 40,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}


class AllSliversDemo extends StatelessWidget {
  const AllSliversDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DefaultTabController(
        length: 2,
        child: CustomScrollView(
          slivers: [
            // 1. 伸缩头部 - SliverAppBar
            SliverAppBar(
              expandedHeight: 200.0,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                title: const Text("Sliver 全能演示"),
                background: Image.network(
                  'https://picsum.photos/800/400',
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // 2. 插入普通组件 - SliverToBoxAdapter
            SliverToBoxAdapter(
              child: Container(
                height: 100,
                color: Colors.amber.withOpacity(0.2),
                child: const Center(child: Text("这是一个普通的 Container (SliverToBoxAdapter)")),
              ),
            ),

            // 3. 网格布局 - SliverGrid
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                delegate: SliverChildBuilderDelegate(
                      (context, index) => Container(
                    color: Colors.blue[100 * (index % 9 + 1)],
                    child: Center(child: Text("网格 $index")),
                  ),
                  childCount: 6,
                ),
              ),
            ),

            // 4. 吸顶 TabBar - 利用 SliverPersistentHeader 自定义
            SliverPersistentHeader(
              pinned: true,
              delegate: _MyDelegate(
                child: Container(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  child: const TabBar(
                    labelColor: Colors.blue,
                    unselectedLabelColor: Colors.grey,
                    tabs: [
                      Tab(text: "最新工具"),
                      Tab(text: "使用频率"),
                    ],
                  ),
                ),
              ),
            ),

            // 5. 填满剩余空间 - SliverFillRemaining
            // 这里放 TabBarView 才能实现内部页面的滑动切换
            SliverFillRemaining(
              child: TabBarView(
                children: [
                  _buildSubList("最新工具列表"),
                  _buildSubList("高频使用列表"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 构建子列表的方法
  Widget _buildSubList(String title) {
    return ListView.builder(
      // 注意：这里必须设置 physics 确保和外层不冲突，或者用 NestedScrollView
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) => ListTile(title: Text("$title - 项目 $index")),
      itemCount: 30,
    );
  }
}

// 辅助类：自定义 PersistentHeader
class _MyDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;
  _MyDelegate({required this.child});

  @override
  Widget build(context, double shrinkOffset, bool overlapsContent) => child;

  @override
  double get maxExtent => 48; // TabBar 的高度
  @override
  double get minExtent => 48;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) => false;
}