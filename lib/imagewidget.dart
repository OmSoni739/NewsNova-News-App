import 'package:flutter/material.dart';

void main() => runApp(ImageExample());
class ImageExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Image Widget")),
        body: Center(
          child: Image.network(
            'https://www.skillsuccess.com/wp-content/uploads/2023/09/flutter-for-beginners-2.jpg',
            height: 300,
            width: 300,
          ),
        ),
      ),
    );
  }
}