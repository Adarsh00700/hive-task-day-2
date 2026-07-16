import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:task_day2/model/task_model.dart';

class HiveService {
  static const String _boxName = 'tasks';

  static Box<TaskModel> get _box => Hive.box<TaskModel>(_boxName);

  static ValueListenable<Box<TaskModel>> get listenable => _box.listenable();

  static Future<void> addTask(TaskModel task) async {
    await _box.add(task);
  }

  static List<TaskModel> getAllTasks() {
    return _box.values.toList();
  }

  static Future<void> updateTask(TaskModel task) async {
    await task.save();
  }

  static Future<void> deleteTask(TaskModel task) async {
    await task.delete();
  }
}
