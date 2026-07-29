import 'package:flutter/material.dart';
import '../../models/task_model.dart';
import '../../providers/task_provider.dart';

class AddEditTaskViewModel extends ChangeNotifier {
  late TextEditingController titleController;
  late TextEditingController tagController;
  late TaskPriority selectedPriority;
  late DateTime startDate;
  late DateTime endDate;

  final Task? initialTask;

  AddEditTaskViewModel({this.initialTask}) {
    titleController = TextEditingController(text: initialTask?.title ?? '');
    tagController = TextEditingController(text: initialTask?.tag ?? '');
    selectedPriority = initialTask?.priority ?? TaskPriority.medium;
    startDate = initialTask?.startDate ?? DateTime.now();
    endDate =
        initialTask?.endDate ?? DateTime.now().add(const Duration(days: 1));
  }

  void setPriority(TaskPriority priority) {
    selectedPriority = priority;
    notifyListeners();
  }

  void updateDate(DateTime pickedDate, bool isStartDate) {
    if (isStartDate) {
      startDate = pickedDate;
      if (endDate.isBefore(startDate)) {
        endDate = startDate.add(const Duration(days: 1));
      }
    } else {
      endDate = pickedDate;
    }
    notifyListeners();
  }

  Future<bool> saveTask(TaskProvider globalProvider) async {
    return await globalProvider.saveOrCreateTask(
      existingId: initialTask?.id,
      rawTitle: titleController.text,
      rawTag: tagController.text,
      priority: selectedPriority,
      startDate: startDate,
      endDate: endDate,
      isCompleted: initialTask?.isCompleted ?? false,
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    tagController.dispose();
    super.dispose();
  }
}
