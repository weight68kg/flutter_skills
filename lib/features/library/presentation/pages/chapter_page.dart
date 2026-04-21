import 'package:flutter/material.dart';
import 'package:skill_pilot/shared/widgets/core_toolbar.dart';

class ChapterPage extends StatelessWidget {
  const ChapterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CoreToolbar(
        title: "章节",
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {},
          )
        ],
      ),
      body: const SafeArea(child: Text("data")),
    );
  }
}
