class TaskModel {
  String title;
  bool isCompleted;

  TaskModel({
    required this.title,
    this.isCompleted = false,
  });

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "isCompleted": isCompleted,
    };
  }

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      title: json["title"],
      isCompleted: json["isCompleted"],
    );
  }
}
