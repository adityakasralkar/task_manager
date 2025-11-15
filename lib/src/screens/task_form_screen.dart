// import 'package:parse_server_sdk_flutter/parse_server_sdk_flutter.dart';

import 'dart:async';
import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../services/task_service.dart';

class TaskFormScreen extends StatefulWidget {
  final TaskModel task;
  final void Function(TaskModel)? onUpdate;

  const TaskFormScreen({super.key, required this.task, this.onUpdate});

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late String _selectedPriority;
  late String _selectedStatus;
  late bool _isCompleted;

  Timer? _debounceTimer;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task.title);
    _descriptionController = TextEditingController(text: widget.task.description ?? '');
    _selectedPriority = widget.task.priority;
    _selectedStatus = widget.task.status;
    _isCompleted = widget.task.isCompleted;

    // Listen to text changes and trigger local update + debounced save
    _titleController.addListener(_onFieldChanged);
    _descriptionController.addListener(_onFieldChanged);
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _titleController.removeListener(_onFieldChanged);
    _descriptionController.removeListener(_onFieldChanged);
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _onFieldChanged() {
    _applyLocalChanges();     // update model & notify parent immediately
    _debouncePersist();       // schedule server save (debounced)
  }

  void _applyLocalChanges() {
    widget.task.title = _titleController.text;
    widget.task.description = _descriptionController.text;
    widget.task.priority = _selectedPriority;
    widget.task.status = _selectedStatus;
    widget.task.isCompleted = _isCompleted;

    // Notify parent (TaskDetail/Home) to rebuild immediately
    if (widget.onUpdate != null) widget.onUpdate!(widget.task);
  }

  void _debouncePersist() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () async {
      await _persistChanges();
    });
  }

  Future<void> _persistChanges() async {
    // Avoid parallel saves
    if (_isSaving) return;
    setState(() => _isSaving = true);
    final success = await TaskService.updateTask(widget.task);
    setState(() => _isSaving = false);

    // Optionally show a small ephemeral feedback (no intrusive snackbars for every save)
    // Comment out if you find it noisy.
    // if (success) { /* saved okay */ } else { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Auto-save failed'))); }
  }

  Future<void> _onManualSavePressed() async {
    if (!_formKey.currentState!.validate()) return;
    // Ensure local model updated
    _applyLocalChanges();
    // Persist immediately
    _debounceTimer?.cancel();
    await _persistChanges();
    // Close dialog/screen and return
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Task'),
        actions: [
          if (_isSaving)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Center(child: SizedBox(width:16, height:16, child:CircularProgressIndicator(strokeWidth:2))),
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Title required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Text('Priority:'),
                  const SizedBox(width: 12),
                  DropdownButton<String>(
                    value: _selectedPriority,
                    items: ['Low', 'Medium', 'High']
                        .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                        .toList(),
                    onChanged: (v) {
                      if (v == null) return;
                      setState(() => _selectedPriority = v);
                      _applyLocalChanges();
                      _debouncePersist();
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Text('Status:'),
                  const SizedBox(width: 12),
                  DropdownButton<String>(
                    value: _selectedStatus,
                    items: ['Pending', 'In Progress', 'Completed']
                        .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                        .toList(),
                    onChanged: (v) {
                      if (v == null) return;
                      setState(() => _selectedStatus = v);
                      _applyLocalChanges();
                      _debouncePersist();
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Text('Completed:'),
                  Checkbox(
                    value: _isCompleted,
                    onChanged: (val) {
                      setState(() => _isCompleted = val ?? false);
                      _applyLocalChanges();
                      _debouncePersist();
                    },
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _onManualSavePressed,
                child: const Text('Save & Close'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}