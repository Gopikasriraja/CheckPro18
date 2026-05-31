class TaskModel {
  final String id;
  final String title;
  final bool completed;

  TaskModel({
    required this.id,
    required this.title,
    required this.completed,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "title": title,
      "completed": completed,
    };
  }

  factory TaskModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return TaskModel(
      id: map["id"] ?? "",
      title: map["title"] ?? "",
      completed: map["completed"] ?? false,
    );
  }
}