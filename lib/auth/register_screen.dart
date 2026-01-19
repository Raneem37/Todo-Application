import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:todo_lastversion/AppTheme.dart';
import 'package:todo_lastversion/auth/login_screen.dart';
import 'package:todo_lastversion/auth/register_screen.dart';
import 'package:todo_lastversion/auth/user_Provider.dart';
import 'package:todo_lastversion/firebase_functions.dart';
import 'package:todo_lastversion/widgets/Button.dart';
import 'package:todo_lastversion/widgets/DefaultTextFormFeild.dart';

class RegisterScreen extends StatelessWidget {
  static const String routeName = 'register' ;
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController= TextEditingController();
  var formkey= GlobalKey<FormState>();
  BuildContext get context =>context;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppTheme.lightbg,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.transparent,
          title: Text("Register " , style: TextStyle( fontSize: 30 , fontWeight: FontWeight.bold ,
              color: AppTheme.primarycolor

          ),),
        ),

        body:
        Container(
          margin: EdgeInsets.all(20),
          child: Form(
            key:formkey ,
            child: Column(
                children: [
                  SizedBox(height: 16,),
                  DefaultTextFormFeild(controller: nameController,
                    hintText: "First Name " ,
                    validator:  (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter some text';
                      }
                      return null;
                    },),
                  // SizedBox(height:16),
                  // DefaultTextFormFeild(
                  //   controller: titleController,
                  //   hintText: "Last Name " ,
                  //   validator:  (value) {
                  //     if (value == null || value.trim().isEmpty) {
                  //       return 'Please enter some text';
                  //     }
                  //     return null;
                  //   },),
                  SizedBox(height:16),
                  DefaultTextFormFeild(
                    controller: TextEditingController(),
                    hintText: "Mail   " ,
                    validator:  (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter some text';
                      }
                      return null;
                    },),
                  SizedBox(height:16),
                  DefaultTextFormFeild(
                    controller: passwordController,
                    hintText: "Password " ,
                    validator:  (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter some text';
                      }
                      return null;
                    },),
                  SizedBox(height:16),
                  // DefaultTextFormFeild(
                  //   controller: titleController,
                  //   hintText: "Confirm Password " ,
                  //   validator:  (value) {
                  //     if (value == null || value.trim().isEmpty) {
                  //       return 'Please enter some text';
                  //     }
                  //     return null;
                  //   },),
                  SizedBox(height: 30),
                  ElevatedButton(onPressed: register ,
                      child: Text("Register " , style: TextStyle(
                          fontWeight: FontWeight.bold ,
                          fontSize: 20,
                          color: Colors.white
                      ),)),
                  TextButton(onPressed: (){Navigator.pushReplacementNamed(context, RegisterScreen.routeName);},
                      child:Text("Already have an account ? log in  "))



                ]
            ),
          ),
        )



    );
  }
  void register (){
    if (formkey.currentState!.validate()) {
      FirebaseFunctions.register(
          name: nameController.text,
          email: emailController.text,
          password: passwordController.text
      ).then(
            (user){
             Provider.of<UserProvider>(context).updateUser(user);
            },
      )

        .catchError((_){
        Fluttertoast.showToast(
            msg:'Something went wrong' ,
            fontSize:16,
            backgroundColor:Colors.red,
            textColor: Colors.white,
            timeInSecForIosWeb: 5,
            toastLength: Toast.LENGTH_LONG);



      });
    }
  }
}
