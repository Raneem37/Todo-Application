import 'package:flutter/cupertino.dart';
import 'package:todo_lastversion/Task_tab/task.dart';
import '../firebase_functions.dart';
import '../models/TaskModel.dart';

class TasksProvider with ChangeNotifier{
  List<TaskModel> tasks = [];
  DateTime selectedDate = DateTime.now();

  Future<void> getTasks() async {
    tasks = await FirebaseFunctions.getAllTasksFromFirestore();
    tasks = tasks
        .where((task) =>
    task.date.year == selectedDate.year&&
    task.date.month == selectedDate.month&&
    task.date.day == selectedDate.day)
        .toList();

     notifyListeners();
  }


 void changeSelectedDate (DateTime date) async {
    selectedDate = date;
    notifyListeners();
 }
}