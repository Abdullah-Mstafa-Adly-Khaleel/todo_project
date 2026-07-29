import 'package:flutter/material.dart';
import '../../../../core/app_strings.dart';

class DateSelectorButtons extends StatelessWidget {
  final DateTime startDate;
  final DateTime endDate;
  final Function(bool isStartDate) onSelectDate;

  const DateSelectorButtons({
    super.key,
    required this.startDate,
    required this.endDate,
    required this.onSelectDate,
  });

  String _formatDate(DateTime date) => '${date.day}/${date.month}/${date.year}';

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () => onSelectDate(true),
            child: Text('${AppStrings.start}${_formatDate(startDate)}'),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: ElevatedButton(
            onPressed: () => onSelectDate(false),
            child: Text('${AppStrings.end}${_formatDate(endDate)}'),
          ),
        ),
      ],
    );
  }
}
