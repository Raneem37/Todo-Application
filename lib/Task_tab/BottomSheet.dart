import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:todo_lastversion/Task_tab/tasks_provider.dart';
import 'package:todo_lastversion/models/TaskModel.dart';
import 'package:todo_lastversion/widgets/Button.dart';

import '../firebase_functions.dart';
import '../widgets/DefaultTextFormFeild.dart';

class Bottomsheet extends StatefulWidget {
  const Bottomsheet({super.key});

  @override
  State<Bottomsheet> createState() => _BottomsheetState();
}

class _BottomsheetState extends State<Bottomsheet> {
    TextEditingController titleController = TextEditingController();
    TextEditingController TextController = TextEditingController();
    DateTime SelectDate = DateTime.now() ;
    DateFormat dateFormat = DateFormat('dd/MM/yyyy');
    var formkey= GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    TextStyle? TitleMediam =Theme.of(context).textTheme.titleLarge ;

    return Padding(
      padding:EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        height: MediaQuery.sizeOf(context).height*0.5,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.horizontal(
            left: Radius.circular(15),
            right: Radius.circular(15),
          ),
          color: Colors.white
        ),
        child: Form(
          key: formkey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text("Add new task " , style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 20),
                textAlign: TextAlign.center,),
              SizedBox(height: 20),
              DefaultTextFormFeild(controller: titleController,
                hintText: "Tilte" ,
                validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter some text';
                }
                return null;
              },),
              SizedBox(height: 20),
              DefaultTextFormFeild(controller: TextController,
                  hintText: "Description ",
              validator:  (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter some text';
                }
                return null;
              },),
              SizedBox(height: 20),
              Text("Select Date" , textAlign: TextAlign.center, style: TitleMediam,),
              InkWell(
                onTap:()async {
                 DateTime? Datetime =  await showDatePicker(context: context,
                      firstDate:DateTime.now(),
                      lastDate:DateTime.now().add(Duration(days: 365)),
                      initialDate: SelectDate,
                      initialEntryMode: DatePickerEntryMode.calendarOnly,
                  );
                 if(SelectDate !=null){
                   {SelectDate = Datetime!;}
                   setState(() {

                   });
                 }
                },
                  child: Text(dateFormat.format(SelectDate) ,
                    textAlign: TextAlign.center, style: TitleMediam,)) ,
              SizedBox(height: 60,),
              DefaultElevatedButton(onPressed:(){
                if (formkey.currentState!.validate()) {
                  addTask() ;
      }
                },
                  TextOFButton: "Add ")
            ],

          ),
        ),

      ),
    );
  }
    void addTask (){
      TaskModel newTask = TaskModel(
          title:titleController.text ,
          description:TextController .text,
          date:SelectDate
      );

      FirebaseFunctions.addTaskToFirestore(newTask).timeout(
        Duration(microseconds:100) ,
          onTimeout :() {
            Navigator.of(context).pop();
            Provider.of<TasksProvider>(context , listen: false ).getTasks();
            Fluttertoast.showToast(
                msg:'Task Added successfully' ,
                fontSize:16,
                backgroundColor:Colors.green,
                textColor: Colors.white,
                timeInSecForIosWeb: 5,
                toastLength: Toast.LENGTH_LONG);
          },
      ).catchError(
          (error) {
            Fluttertoast.showToast(
                msg:'Something went wrong' ,
            fontSize:16,
            backgroundColor:Colors.red,
            textColor: Colors.white,
            timeInSecForIosWeb: 5,
            toastLength: Toast.LENGTH_LONG);
            print(error);
          },
      );
    }

}

