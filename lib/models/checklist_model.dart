import 'task_model.dart';

class ChecklistModel {
  final String id;
  final String userId;
  final String title;
  final String description;
  final String category;
  final String priority;
  final bool completed;
  final DateTime createdAt;
  final DateTime? dueDate;
  final List<TaskModel> tasks;

  ChecklistModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.category,
    required this.priority,
    required this.completed,
    required this.createdAt,
    this.dueDate,
    required this.tasks,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "userId": userId,
      "title": title,
      "description": description,
      "category": category,
      "priority": priority,
      "completed": completed,
      "createdAt": createdAt.toIso8601String(),
      "dueDate": dueDate?.toIso8601String(),
      "tasks": tasks.map((e) => e.toMap()).toList(),
    };
  }

  factory ChecklistModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return ChecklistModel(
      id: map["id"] ?? "",
      userId: map["userId"] ?? "",
      title: map["title"] ?? "",
      description: map["description"] ?? "",
      category: map["category"] ?? "",
      priority: map["priority"] ?? "Medium",
      completed: map["completed"] ?? false,
      createdAt:
          DateTime.tryParse(
                map["createdAt"] ?? "",
              ) ??
              DateTime.now(),
      dueDate:
          map["dueDate"] != null
              ? DateTime.tryParse(
                  map["dueDate"],
                )
              : null,
      tasks:
          (map["tasks"] as List<dynamic>? ?? [])
              .map(
                (e) => TaskModel.fromMap(
                  Map<String, dynamic>.from(e),
                ),
              )
              .toList(),
    );
  }
}