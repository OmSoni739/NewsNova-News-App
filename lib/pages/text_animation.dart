import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:NewsNova/splashscreen.dart'; // your zoom logo animation file

class TextSplashScreen extends StatefulWidget {
  const TextSplashScreen({super.key});

  @override
  State<TextSplashScreen> createState() => _TextSplashScreenState();
}

class _TextSplashScreenState extends State<TextSplashScreen> {
  @override
  void initState() {
    super.initState();

    // Wait for the text animation to complete, then go to logo animation
    Future.delayed(const Duration(milliseconds: 3500), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const SplashScreen()), // logo animation
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Transform.translate(
          offset: Offset(0, 10), // subtle downward arc effect
          child: DefaultTextStyle(
            style: TextStyle(
              fontFamily: 'BebasNeue',
              fontSize: 65,
              fontWeight: FontWeight.w500,
              color: Colors.red,
              letterSpacing: 4,
              shadows: [
                Shadow(
                  blurRadius: 10.0,
                  color: Colors.red.shade900,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: AnimatedTextKit(
              totalRepeatCount: 1,
              isRepeatingAnimation: false,
              animatedTexts: [
                TyperAnimatedText(
                  'News Nova',
                  speed: Duration(milliseconds: 150),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}