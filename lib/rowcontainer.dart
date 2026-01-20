import 'package:flutter/material.dart';

void main() => runApp(RowExample());

class RowExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Row Widget")),
        body: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.star),
            SizedBox(width: 10),
            Text("Star Row"),
          ],
        ),
      ),
    );
  }
}