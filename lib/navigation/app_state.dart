import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  String? selectedTaskId;
  bool creatingTask = false;

  void selectTask(String id) {
    selectedTaskId = id;
    creatingTask = false;
    notifyListeners();
  }

  void goHome() {
    selectedTaskId = null;
    creatingTask = false;
    notifyListeners();
  }

  void createTask() {
    creatingTask = true;
    notifyListeners();
  }
}
