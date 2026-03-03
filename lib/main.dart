import 'package:flutter/material.dart';
import 'dart:math';
void main(){
  runApp(MaterialApp(home:ColorChange()));
}
class ColorChange extends StatefulWidget{
@override
_ColorChangeState createState()=>_ColorChangeState();
}
class _ColorChangeState extends State<ColorChange>{
  Color bgcolor=Colors.white;
  void changeColor(){
    final random=Random();
    setState((){
      bgcolor=Color.fromARGB(255,
      random.nextInt(256),
      random.nextInt(256),
      random.nextInt(256),
      );
    });
  }

@override
Widget build(BuildContext context){
  return Scaffold(
    backgroundColor: bgcolor,
    appBar:AppBar(title:Text("Color Changing App")),
    body:Padding(
      padding:EdgeInsetsGeometry.all(20),
      child:Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed:(){
              setState((){
                bgcolor=Colors.white;
              });
            },
            child:Text("Reset Color")
              ),
        ],
      ),
    ),
  );
}
}         