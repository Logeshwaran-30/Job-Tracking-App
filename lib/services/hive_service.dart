import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/job_application.dart';

class HiveService extends ChangeNotifier {
  static late Box<JobApplication> _box;

  static Future<void> init() async {
    _box = await Hive.openBox<JobApplication>('job_applications');
  }

  List<JobApplication> get all => _box.values.toList();

  void add(JobApplication app) {
    _box.put(app.id, app);
    notifyListeners();
  }

  void update(String id, JobApplication updated) {
    _box.put(id, updated);
    notifyListeners();
  }

  void delete(String id) {
    _box.delete(id);
    notifyListeners();
  }
}
