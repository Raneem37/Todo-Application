import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:todo_lastversion/models/userModel.dart';

class UserProvider with ChangeNotifier {
  UserModel? currentUser ;


  void updateUser (UserModel? user) {
    currentUser= user ;
    notifyListeners();
  }
}