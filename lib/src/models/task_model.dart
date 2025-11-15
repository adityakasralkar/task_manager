import 'package:parse_server_sdk_flutter/parse_server_sdk_flutter.dart';

class TaskModel {
  String? id;
  String title;
  String? description;
  DateTime? dueDate;
  String priority;
  String status;
  bool isCompleted;
  ParseUser? owner;
  DateTime? createdAt;
  DateTime? updatedAt;

  TaskModel({
    this.id,
    required this.title,
    this.description,
    this.dueDate,
    this.priority = 'Low',
    this.status = 'Pending',
    this.isCompleted = false,
    this.owner,
    this.createdAt,
    this.updatedAt,
  });

  factory TaskModel.fromParse(ParseObject object) {
    return TaskModel(
      id: object.objectId,
      title: object.get<String>('title') ?? '',
      description: object.get<String>('description'),
      dueDate: object.get<DateTime>('dueDate'),
      priority: object.get<String>('priority') ?? 'Low',
      status: object.get<String>('status') ?? 'Pending',
      isCompleted: object.get<bool>('isCompleted') ?? false,
      owner: object.get<ParseUser>('owner'),
      createdAt: object.createdAt,
      updatedAt: object.updatedAt,
    );
  }

  ParseObject toParse() {
    final task = ParseObject('Task');
    if (id != null) task.objectId = id;
    task.set('title', title);
    task.set('description', description ?? '');
    task.set('dueDate', dueDate);
    task.set('priority', priority);
    task.set('status', status);
    task.set('isCompleted', isCompleted);
    if (owner != null) {
      task.set('owner', owner);
    }
    return task;
  }
}
