import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:todo_lastversion/models/TaskModel.dart';

import 'models/userModel.dart';

class FirebaseFunctions {
  static CollectionReference<TaskModel> getTaskCollection() =>
      FirebaseFirestore.instance.collection('tasks').withConverter <TaskModel>(
          fromFirestore:(docSnapshot,_)=>
        TaskModel.fromJson(docSnapshot.data()!),
          toFirestore:(taskModel ,_) => taskModel.toJson() ,
      );

  static CollectionReference<UserModel> getUsersCollection() =>
      FirebaseFirestore.instance.collection('tasks').withConverter <UserModel>(
          fromFirestore:(docSnapshot,_)=>
        UserModel.fromJson(docSnapshot.data()!),
          toFirestore:(userModel ,_) => userModel.toJson() ,
      );

  static Future<void> addTaskToFirestore(TaskModel task) {
    CollectionReference<TaskModel> taskCollection = getTaskCollection() ;
    DocumentReference<TaskModel> doc = taskCollection.doc() ;
    task.id = doc.id;
    return doc.set(task) ;
  }

  static Future<List<TaskModel>>getAllTasksFromFirestore() async {
    CollectionReference<TaskModel> tasksCollection = getTaskCollection();
    QuerySnapshot<TaskModel> querySnapshot = await tasksCollection.get () ;
    return querySnapshot.docs.map((docSnapshot)=> docSnapshot.data()).toList();

  }

  static Future<void> deleteTaskFromFirebase (String taskId) async {
    CollectionReference<TaskModel> tasksCollection = getTaskCollection();
    return tasksCollection.doc(taskId).delete();

  }

  static Future<UserModel> register ({
    required String name ,
    required String email ,
    required String password ,
}) async {
    UserCredential credential =
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    UserModel user = UserModel(
        id: credential.user!.uid,
        name: name,
        email: email);

    CollectionReference<UserModel> usersCollection = getUsersCollection();
    await usersCollection.doc(user.id).set(user);
    return user ;
  }

    static Future<UserModel> login({
      required String email ,
      required String password ,
    }) async {
      UserCredential credential =
      await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email,
          password: password
      );

      CollectionReference<UserModel> userCollection = getUsersCollection();
      DocumentSnapshot<UserModel> docSnapshot =
          await userCollection.doc(credential.user!.uid). get();
      return docSnapshot.data()! ;

    }

    Future<void> logout() => FirebaseAuth.instance.signOut() ;

  }



