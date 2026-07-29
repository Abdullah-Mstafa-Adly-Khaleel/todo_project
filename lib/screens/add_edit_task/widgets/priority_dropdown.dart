import 'package:flutter/material.dart';
import '../../../models/task_model.dart';

class PriorityDropdown extends StatelessWidget {
  final TaskPriority selectedPriority;
  final ValueChanged<TaskPriority?> onChanged;

  const PriorityDropdown({
    super.key,
    required this.selectedPriority,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButton<TaskPriority>(
      value: selectedPriority,
      isExpanded: true,
      onChanged: onChanged,
      items: TaskPriority.values.map((p) {
        return DropdownMenuItem(value: p, child: Text(p.name.toUpperCase()));
      }).toList(),
    );
  }
}
