import 'package:first_project_vs/core/app_colors.dart';
import 'package:flutter/material.dart';
import '../models/task_model.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const TaskTile({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
    required this.onEdit,
  });

Color _getPriorityColor(TaskPriority priority) {
  switch (priority) {
    case TaskPriority.high:
      return AppColors.highPriority;
    case TaskPriority.medium:
      return AppColors.mediumPriority;
    case TaskPriority.low:
      return AppColors.lowPriority;
  }
}

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: task.isCompleted ? const Color(0xfff8fafc) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border(
          left: BorderSide(
            color: task.isCompleted
                ? Colors.grey.shade300
                : _getPriorityColor(task.priority),
            width: 5,
          ),
        ),
        boxShadow: task.isCompleted
            ? []
            : const [
                BoxShadow(
                  color: Color(0x05000000),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: Row(
          children: [
            // 1. مربع الاختيار
            InkWell(
              onTap: onToggle,
              borderRadius: BorderRadius.circular(6),
              child: Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: task.isCompleted
                      ? const Color(0xff5c73e7)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: task.isCompleted
                        ? const Color(0xff5c73e7)
                        : const Color(0xff94a3b8),
                    width: 2,
                  ),
                ),
                child: task.isCompleted
                    ? const Icon(Icons.check, size: 14, color: Colors.white)
                    : null,
              ),
            ),
            const SizedBox(width: 10),

            // 2. تفاصيل المهمة (العنوان، التصنيف، والتواريخ)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // العنوان (العنوان يقطع مع 3 نقط عند الكبر)
                  Text(
                    task.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: task.isCompleted
                          ? const Color(0xffcbd5e1)
                          : const Color(0xff334155),
                      decoration: task.isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      // Tag المعالجة لقطع النص بنقاط (...) عند الطول الزائد
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 90),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: task.isCompleted
                                ? const Color(0xfff1f5f9)
                                : const Color(0xffe0e7ff),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            task.tag,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis, // 3 نقاط هنا
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: task.isCompleted
                                  ? Colors.grey
                                  : const Color(0xff3b59c9),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Icon(
                        Icons.date_range,
                        size: 12,
                        color: task.isCompleted
                            ? Colors.grey.shade400
                            : const Color(0xff64748b),
                      ),
                      const SizedBox(width: 2),
                      Expanded(
                        child: Text(
                          '${_formatDate(task.startDate)} - ${_formatDate(task.endDate)}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10,
                            color: task.isCompleted
                                ? Colors.grey.shade400
                                : const Color(0xff64748b),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 3. أزرار التحكم (التعديل والحذف)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  visualDensity: VisualDensity.compact,
                  constraints: const BoxConstraints(),
                  padding: const EdgeInsets.all(4),
                  icon: const Icon(
                    Icons.edit_outlined,
                    color: Color(0xff3b59c9),
                    size: 18,
                  ),
                  onPressed: onEdit,
                ),
                const SizedBox(width: 4),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  constraints: const BoxConstraints(),
                  padding: const EdgeInsets.all(4),
                  icon: Icon(
                    Icons.delete_outline,
                    color: task.isCompleted
                        ? const Color(0xffcbd5e1)
                        : const Color(0xfff43f5e),
                    size: 18,
                  ),
                  onPressed: onDelete,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
