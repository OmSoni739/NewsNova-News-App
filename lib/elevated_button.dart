import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(ButtonExample());

class ButtonExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Button Widget")),
        body: Center(
          child: ElevatedButton(onPressed: () {
            print("Button Clicked");
          },
           child: Text("Click Me"),
          ),
        ),
      ),
    );
  }
}