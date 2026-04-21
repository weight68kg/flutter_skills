// 统一封装，方便后续全 App 修改风格
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CoreToolbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool centerTitle;
  final bool canBack;
  final List<Widget>? actions ;

  const CoreToolbar({
    super.key,
    required this.title,
    this.centerTitle = false,
    this.canBack = true,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      // 1. 标题设置
      title: Align(alignment: Alignment.centerLeft, child: Text(title)),
      centerTitle: centerTitle,
      // 标题居中（M3在Android上默认居左，iOS默认居中）
      titleSpacing: 0,

      // 2. 交互与反馈
      leading: canBack
          ? IconButton(
              icon: const Icon(Icons.arrow_back_ios),
              onPressed: () => print('返回'),
            )
          : null,
      actions:actions ,

      // 3. 视觉样式 (Material 3 特色)
      elevation: 0,
      // 基础阴影，M3 建议设为 0
      scrolledUnderElevation: 4.0,
      // 当内容滚动到 AppBar 下方时的阴影高度
      backgroundColor: Theme.of(context).colorScheme.surface,
      // 背景色
      surfaceTintColor: Theme.of(context).colorScheme.primary,
      // 滚动时叠加的色调

      // 4. 形状与边距
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
      ),

      // 5. 底部延伸 (常用于放置 TabBar)
      // bottom: const PreferredSize(
      //   preferredSize: Size.fromHeight(kToolbarHeight),
      //   child: Padding(
      //     padding: EdgeInsets.only(bottom: 0.0),
      //     child: Text("当前正在监控 5 个本地模块", style: TextStyle(fontSize: 12)),
      //   ),
      // ),

      // 6. 系统状态栏适配
      systemOverlayStyle: SystemUiOverlayStyle.dark, // 甚至可以控制状态栏文字颜色
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
