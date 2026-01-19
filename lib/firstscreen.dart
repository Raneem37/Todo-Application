import 'package:flutter/material.dart';
import 'AppTheme.dart';
import 'package:todo_lastversion/Task_tab/BottomSheet.dart';
import 'package:todo_lastversion/Task_tab/tasktab.dart';
import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'Settings-Tab/settingsTab.dart';

class Firstscreen extends StatefulWidget {
  static const routename = "/home" ;

  @override
  State<Firstscreen> createState() => _FirstscreenState();
}

class _FirstscreenState extends State<Firstscreen> {
  List<Widget> tabs =[
    Tasktab(),
    Settingstab()
  ];

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      tabs[currentIndex],
      bottomNavigationBar: BottomAppBar(
        padding: EdgeInsets.zero,
        color: Colors.white,
        shape: CircularNotchedRectangle(),
        notchMargin: 5,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        child: BottomNavigationBar(

            elevation: 0,
            currentIndex: currentIndex,
            // landscapeLayout: BottomNavigationBarLandscapeLayout.centered,
            onTap:(index) => setState(()=> currentIndex = index
            ) ,
            items:[ BottomNavigationBarItem(icon: Icon(Icons.list, size: 25,) , label: "List"),
              BottomNavigationBarItem(icon: Icon(Icons.settings, size: 25,) , label:  "settings")]),
      ),

      floatingActionButton: FloatingActionButton(onPressed: (){
        showModalBottomSheet(

            context: context,
            isScrollControlled: true,
            builder: (_)=> Bottomsheet());
      },
        child:
        Icon(Icons.add , size: 40,),) ,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      backgroundColor: AppTheme.lightbg,
    ) ;
  }
}