import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_colors.dart';
import '../../core/app_strings.dart';
import '../../models/task_model.dart';
import '../../providers/task_provider.dart';
import 'add_edit_task_view_model.dart';
import 'widgets/custom_text_field.dart';
import 'widgets/date_selector_buttons.dart';
import 'widgets/priority_dropdown.dart';

class AddEditTaskScreen extends StatelessWidget {
  final Task? task;

  const AddEditTaskScreen({super.key, this.task});

  @override
  Widget build(BuildContext context) {
    final isEditing = task != null;

    return ChangeNotifierProvider(
      create: (_) => AddEditTaskViewModel(initialTask: task),
      child: Scaffold(
        appBar: AppBar(
          title: Text(isEditing ? AppStrings.editTask : AppStrings.addNewTask),
        ),
        body: Consumer<AddEditTaskViewModel>(
          builder: (context, viewModel, child) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  CustomTextField(
                    controller: viewModel.titleController,
                    label: AppStrings.taskTitle,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    controller: viewModel.tagController,
                    label: AppStrings.tagHint,
                  ),
                  const SizedBox(height: 16),
                  DateSelectorButtons(
                    startDate: viewModel.startDate,
                    endDate: viewModel.endDate,
                    onSelectDate: (isStartDate) async {
                      final DateTime now = DateTime.now();
                      // لتجاهل الوقت (الساعات والدقائق) والتركيز على تاريخ اليوم فقط
                      final DateTime today = DateTime(
                        now.year,
                        now.month,
                        now.day,
                      );

                      final DateTime initial = isStartDate
                          ? (viewModel.startDate.isBefore(today)
                                ? today
                                : viewModel.startDate)
                          : viewModel.endDate;

                      final picked = await showDatePicker(
                        context: context,
                        initialDate: initial,
                        // 1. تاريخ البداية لا يمكن أن يكون قبل اليوم (today)
                        // 2. تاريخ النهاية لا يمكن أن يكون قبل تاريخ البداية المختار
                        firstDate: isStartDate ? today : viewModel.startDate,
                        lastDate: DateTime(2030),
                      );

                      if (picked != null) {
                        viewModel.updateDate(picked, isStartDate);
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  PriorityDropdown(
                    selectedPriority: viewModel.selectedPriority,
                    onChanged: (val) {
                      if (val != null) viewModel.setPriority(val);
                    },
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () async {
                      final globalProvider = context.read<TaskProvider>();
                      final success = await viewModel.saveTask(globalProvider);

                      if (!context.mounted) return;

                      if (success) {
                        Navigator.pop(context);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please enter a valid task title'),
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                      backgroundColor: AppColors.primary,
                    ),
                    child: Text(
                      isEditing ? AppStrings.updateTask : AppStrings.saveTask,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
