import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_lastversion/Task_tab/task.dart';
import 'package:todo_lastversion/Task_tab/tasks_provider.dart';
import '../AppTheme.dart';
import '../models/TaskModel.dart';

class Tasktab extends StatefulWidget {

  @override
  State<Tasktab> createState() => _TasktabState();
}

class _TasktabState extends State<Tasktab> {
  bool shouldGetTasks = true ;

  @override
  Widget build(BuildContext context) {
    double screenheight = MediaQuery.sizeOf(context).height;
    TasksProvider tasksProvider = Provider.of<TasksProvider>(context) ;
   if (shouldGetTasks) {
     tasksProvider.getTasks();
     shouldGetTasks = false;
   }

    return Scaffold(
      backgroundColor: AppTheme.lightbg,
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                color: AppTheme.primarycolor,
                height: screenheight * 0.15,
                width: double.infinity,
              ),
              Positioned(
                top: 40,
                left: 20,
                child: Text(
                  "To Do List ",
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.white,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 100),
                child: EasyInfiniteDateTimeLine(
                  firstDate: DateTime.now().subtract(Duration(days: 365)),
                  focusDate: tasksProvider.selectedDate,
                  lastDate: DateTime.now().add(Duration(days: 365)),
                  onDateChange: (selectedDate){
                    tasksProvider.changeSelectedDate(selectedDate);
                    tasksProvider.getTasks();
                  },
                  showTimelineHeader: false,
                  activeColor: AppTheme.white,
                  dayProps: EasyDayProps(
                    height: 79,
                    width: 78,
                    dayStructure: DayStructure.dayNumDayStr,
                    inactiveDayStyle: DayStyle(
                      decoration: BoxDecoration(color: AppTheme.white),
                      dayNumStyle: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                      dayStrStyle: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    activeDayStyle: DayStyle(
                      borderRadius: 0,
                      dayStrStyle:
                      TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppTheme.primarycolor,
                      ),
                      dayNumStyle: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: AppTheme.primarycolor,
                      ),
                    ),
                    todayStyle: DayStyle(
                      decoration: BoxDecoration(color: AppTheme.white),
                      dayNumStyle: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                      dayStrStyle: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.only(top: 20),
              itemBuilder: (_, index) => Task(tasksProvider.tasks[index]),
              itemCount:tasksProvider.tasks.length,
            ),
          ),
        ],
      ),

    );

  }



}
