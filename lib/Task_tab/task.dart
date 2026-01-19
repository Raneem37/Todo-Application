
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:todo_lastversion/Task_tab/tasks_provider.dart';
import 'package:todo_lastversion/firebase_functions.dart';
import 'package:todo_lastversion/models/TaskModel.dart';

import '../AppTheme.dart';

class Task extends StatelessWidget {
  TaskModel task ;
   Task(this.task);

  @override
  Widget build(BuildContext context) {

    return Container(
      margin: EdgeInsets.symmetric(vertical: 8 , horizontal: 20),
      child: Slidable(
        startActionPane: ActionPane(
          motion: const ScrollMotion(),
          dismissible: DismissiblePane(onDismissed: () {}),
          children: [
            SlidableAction(
              onPressed:(_){
                FirebaseFunctions.deleteTaskFromFirebase(task.id)
                .timeout(
                  Duration(microseconds: 100),
                    onTimeout:
                    () => Provider.of<TasksProvider>(context, listen: false).getTasks() ,
                ).catchError((_){
                  Fluttertoast.showToast(msg: 'Something went wrong' ,
                      fontSize:16,
                      backgroundColor:Colors.red,
                      textColor: Colors.white,
                      timeInSecForIosWeb: 5,
                      toastLength: Toast.LENGTH_LONG);
                }) ;
              },
              backgroundColor: const Color(0xFFFE4A49),
              foregroundColor: Colors.white,
              icon: Icons.delete,
              label: 'Delete',
            ),
      ]),

        child: Container(
          decoration: BoxDecoration(
              color: AppTheme.white,
            borderRadius: BorderRadius.circular(10)
          ),
          padding: EdgeInsets.all(20),

          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10)
                ),
                margin: EdgeInsets.only(left: 20 , right: 30),
                height: 64,
                width: 8,

              ),
              Column(
                children: [
                  Text(task.title, style: Theme.of(context).textTheme.titleLarge),
                  Text(task.description),
                ],
              ),
              Spacer(),

              Container(
                decoration: BoxDecoration(
                  color:AppTheme.primarycolor,
                  borderRadius: BorderRadius.circular(10)
                ),
                padding: EdgeInsets.only(left: 8),
                width: 60,
                height: 40,

                child: Row(children: [
                  Icon(Icons.check_sharp, size: 40, color: AppTheme.white),
                ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
