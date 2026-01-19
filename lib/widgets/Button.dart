
import 'package:flutter/material.dart';


class DefaultElevatedButton extends StatelessWidget {
  String TextOFButton ;
  VoidCallback onPressed ;


   DefaultElevatedButton({required this.onPressed , required this.TextOFButton});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
            fixedSize: Size(20,30)
        ),
          onPressed: onPressed, child: Text(TextOFButton, style: TextStyle(
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.bold
      ),)),
    );
  }
}
