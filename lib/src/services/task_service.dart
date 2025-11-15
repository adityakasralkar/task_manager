import 'package:parse_server_sdk_flutter/parse_server_sdk_flutter.dart';
import '../models/task_model.dart';

class TaskService {
  static Future<List<TaskModel>> getTasks() async {
    final query = QueryBuilder<ParseObject>(ParseObject('Task'))
      ..orderByDescending('createdAt');
    final response = await query.query();

    if (response.success && response.results != null) {
      return response.results!
          .map((e) => TaskModel.fromParse(e as ParseObject))
          .toList();
    }
    return [];
  }

  static Future<bool> createTask(TaskModel task) async {
    final ParseObject obj = task.toParse();
    final response = await obj.save();
    return response.success;
  }

  static Future<bool> updateTask(TaskModel task) async {
    if (task.id == null) return false;
    final ParseObject obj = task.toParse();
    final response = await obj.save();
    return response.success;
  }

  static Future<bool> deleteTask(String id) async {
    final task = ParseObject('Task')..objectId = id;
    final response = await task.delete();
    return response.success;
  }

  static Future<bool> toggleTaskCompletion(TaskModel task) async {
    task.isCompleted = !task.isCompleted;
    return updateTask(task);
  }
}