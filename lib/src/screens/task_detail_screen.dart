import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../services/task_service.dart';
import 'task_form_screen.dart';

class TaskDetailScreen extends StatefulWidget {
  TaskModel task;

  TaskDetailScreen({super.key, required this.task});

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  bool _isLoading = false;

  /// Toggle completion status
  Future<void> toggleCompletion() async {
    setState(() => _isLoading = true);
    bool success = await TaskService.toggleTaskCompletion(widget.task);
    if (success) {
      setState(() {
        widget.task.isCompleted = !widget.task.isCompleted;
      });
    }
    setState(() => _isLoading = false);
  }

  /// Delete task
  Future<void> deleteTask() async {
    bool success = await TaskService.deleteTask(widget.task.id!);
    if (success) {
      Navigator.pop(context, true); // Return to HomeScreen with refresh
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Task deleted')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to delete task')),
      );
    }
  }

  /// Edit task
  Future<void> editTask() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TaskFormScreen(
          task: widget.task,
          onUpdate: (updatedTask) {
            setState(() {
              widget.task = updatedTask; // Immediate UI update
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: editTask,
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: deleteTask,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.task.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              widget.task.description ?? '',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                const Text(
                  'Completed: ',
                  style: TextStyle(fontSize: 18),
                ),
                Checkbox(
                  value: widget.task.isCompleted,
                  onChanged: (val) => toggleCompletion(),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'Priority: ${widget.task.priority}',
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              'Status: ${widget.task.status}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 24),
            Text(
              'Created At: ${widget.task.createdAt != null ? widget.task.createdAt.toString() : 'N/A'}',
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
