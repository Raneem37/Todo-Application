import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:todo_lastversion/AppTheme.dart';
import 'package:todo_lastversion/auth/register_screen.dart';
import 'package:todo_lastversion/auth/user_Provider.dart';
import 'package:todo_lastversion/firstscreen.dart';
import 'package:todo_lastversion/widgets/Button.dart';
import 'package:todo_lastversion/widgets/DefaultTextFormFeild.dart';

import '../firebase_functions.dart';

class LoginScreen extends StatelessWidget {
  static const String routeName = 'login';

  TextEditingController titleController = TextEditingController();
  TextEditingController TextController = TextEditingController();
  var formkey = GlobalKey<FormState>();

  BuildContext get context =>context;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppTheme.lightbg,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.transparent,
          title: Text(
            "Login", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,
              color: AppTheme.primarycolor

          ),),
        ),

        body:
        Container(
          margin: EdgeInsets.all(20),
          child: Form(
            key: formkey,
            child: Column(
                children: [
                  SizedBox(height: 16,),
                  DefaultTextFormFeild(controller: titleController,
                    hintText: "Mail ",
                    validator: (value) {
                      if (value == null || value
                          .trim()
                          .isEmpty) {
                        return 'Please enter some text';
                      }
                      return null;
                    },),
                  SizedBox(height: 16),
                  DefaultTextFormFeild(
                    isPassword: true,
                    controller: TextEditingController(),
                    hintText: "Password ",
                    validator: (value) {
                      if (value == null || value
                          .trim()
                          .isEmpty) {
                        return 'Please enter some text';
                      }
                      return null;
                    },),
                  SizedBox(height: 30),
                  ElevatedButton(onPressed: login,
                      child: Text("Login ", style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Colors.white
                      ),)),
                  TextButton(onPressed: () {
                    Navigator.pushReplacementNamed(
                        context, RegisterScreen.routeName);
                  },
                      child: Text("Don't have account ? sign up "))


                ]
            ),
          ),
        )


    );}



    void login() {
      if (formkey.currentState!.validate()) {
        void register() {
          if (formkey.currentState!.validate()) {
            FirebaseFunctions.login(
                email: titleController.text,
                password: TextController.text
            ).then(
                  (user) {
                    Provider.of<UserProvider>(context).updateUser(user); },
            )

                .catchError((_) {
              Fluttertoast.showToast(
                  msg: 'Something went wrong',
                  fontSize: 16,
                  backgroundColor: Colors.red,
                  textColor: Colors.white,
                  timeInSecForIosWeb: 5,
                  toastLength: Toast.LENGTH_LONG);
            });
          }
        }
      }
    }
  }
