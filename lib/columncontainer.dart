import 'package:flutter/material.dart';
void main() => runApp(ColumnExample());
class ColumnExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Column Widget")),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Line 1"),
            Text("Line 2"),
            Text("Line 3"),
          ],
        ),
      ),
    );
  }
}
