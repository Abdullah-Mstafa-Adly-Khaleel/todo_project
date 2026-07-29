enum TaskPriority { high, medium, low }

class Task {
  final int? id;
  final String title;
  bool isCompleted;
  final TaskPriority priority;
  final String tag;
  final DateTime startDate;
  final DateTime endDate;

  Task({
    this.id,
    required this.title,
    this.isCompleted = false,
    this.priority = TaskPriority.medium,
    this.tag = 'General',
    required this.startDate,
    required this.endDate,
  });

  // 1. تحويل Object -> Map لتخزينه في SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'isCompleted': isCompleted ? 1 : 0,
      'priority': priority.index, // حفظه كـ int متوافق مع قاعدة البيانات
      'tag': tag,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
    };
  }

  // 2. تحويل Map -> Object لقراءته من SQLite
  factory Task.fromMap(Map<String, dynamic> map) {
    int priorityIndex = map['priority'] is int
        ? map['priority']
        : TaskPriority.medium.index;

    // الحماية من تحول الـ index لخارج الحدود
    if (priorityIndex < 0 || priorityIndex >= TaskPriority.values.length) {
      priorityIndex = TaskPriority.medium.index;
    }

    return Task(
      id: map['id'],
      title: map['title'],
      isCompleted: map['isCompleted'] == 1,
      priority: TaskPriority.values[priorityIndex],
      tag: map['tag'],
      startDate: DateTime.parse(map['startDate']),
      endDate: DateTime.parse(map['endDate']),
    );
  }
}
