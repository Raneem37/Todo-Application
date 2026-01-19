
import 'package:flutter/material.dart';

class AppTheme {
  static const Color primarycolor = Color(0xFF5D9CEC) ;
  static const lightbg = Color(0xFFDFECDB) ;
  static const darkbg = Color(0xFF200E32) ;
  static const white = Color(0xFFFFFFFF) ;
  static const black = Color(0xFF383838);

  static ThemeData lightTheme = ThemeData(
    bottomNavigationBarTheme:
    BottomNavigationBarThemeData(
      elevation: 0,
      type: BottomNavigationBarType.fixed ,
      backgroundColor:Colors.transparent ,
      showSelectedLabels: false ,
      showUnselectedLabels: false,
      selectedItemColor: primarycolor ,
      unselectedItemColor: Colors.grey ,
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primarycolor ,
      foregroundColor: white ,
      shape: CircleBorder(
        side: BorderSide(color: white , width: 4)
      )
    ) ,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primarycolor ,

      )
    ),

    textTheme: TextTheme(
      titleLarge: TextStyle(
        fontSize:18 ,
        fontWeight: FontWeight.bold
      )
    )


  );




  static ThemeData darkTheme = ThemeData();




}