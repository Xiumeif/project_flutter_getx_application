 import 'package:flutter/material.dart';

class CustomInputWidgets extends StatelessWidget {
  String? hintText, label;
  TextEditingController? controller;
  CustomInputWidgets({super.key, this.controller,this.hintText, this.label});
 
   @override
   Widget build(BuildContext context) {
     return Container(
       margin: EdgeInsets.symmetric(
           vertical: 5
       ),
       child: TextField(
         controller: controller,
         decoration: InputDecoration(
             border: OutlineInputBorder(
                 borderRadius: BorderRadius.all(Radius.circular(10)),
                 borderSide: BorderSide(width: 2, color: Colors.black38)
             ),
             focusedBorder: OutlineInputBorder(
                 borderRadius: BorderRadius.all(Radius.circular(10)),
                 borderSide: BorderSide(width: 2, color: Colors.black38)
             ),
             hintText: (hintText?? ""),
             labelText: (label?? ""),
         ),
       ),
     );
   }
 }
 