import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/course_editor_provider.dart';
import '../providers/course_list_provider.dart';

class CourseCreateSheet extends ConsumerStatefulWidget {
  const CourseCreateSheet({super.key});

  @override
  ConsumerState<CourseCreateSheet> createState() => _CourseCreateSheetState();
}

class _CourseCreateSheetState extends ConsumerState<CourseCreateSheet> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(courseEditorProvider);
    final bottom = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(left: 16, right: 16, top: 12, bottom: bottom + 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Text('创建课程', style: Theme.of(context).textTheme.titleMedium),
              const Spacer(),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          const SizedBox(height: 8),

          TextField(
            controller: _titleController,
            decoration: InputDecoration(
              labelText: '课程标题（必填）',
              border: const OutlineInputBorder(),
              errorText: state.error,
            ),
            textInputAction: TextInputAction.next,
            onChanged: (value) => ref.read(courseEditorProvider.notifier).setTitle(value),
          ),
          const SizedBox(height: 12),

          TextField(
            controller: _descController,
            decoration: const InputDecoration(
              labelText: '简介（可选）',
              border: OutlineInputBorder(),
            ),
            minLines: 2,
            maxLines: 4,
            onChanged: (value) => ref.read(courseEditorProvider.notifier).setDescription(value),
          ),

          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: state.isSubmitting
                  ? null
                  : () async {
                      final ok = await ref.read(courseEditorProvider.notifier).submit();
                      if (!context.mounted) return;
                      if (ok) {
                        ref.read(courseListProvider.notifier).refresh();
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('课程创建成功')),
                        );
                      }
                    },
              child: state.isSubmitting
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('创建'),
            ),
          ),
        ],
      ),
    );
  }
}
