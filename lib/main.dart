
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_lastversion/Task_tab/tasks_provider.dart';
import 'package:todo_lastversion/auth/login_screen.dart';
import 'package:todo_lastversion/auth/register_screen.dart';
import 'package:todo_lastversion/auth/user_Provider.dart';
import 'firstscreen.dart';
import 'AppTheme.dart';

Future<void> main ()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(
  MultiProvider(providers: [
    ChangeNotifierProvider(
        create:(_) => TasksProvider(),
    ),
    ChangeNotifierProvider(create: (_) => UserProvider())
  ], 
    
    child: TodoApp()
  ) ,
  );
}


class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Firstscreen() ,
      routes:{
        '/home': (context) =>Firstscreen(),
        'register': (context) =>RegisterScreen(),
        'login': (context) =>LoginScreen(),
      },
        initialRoute:Firstscreen.routename ,
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.light,
    );
  }
}
