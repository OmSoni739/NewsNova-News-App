import 'dart:async';
import 'package:flutter/material.dart';
import 'package:NewsNova/pages/landing_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _zoomInController;
  late AnimationController _zoomOutController;
  late Animation<double> _zoomInAnimation;
  late Animation<double> _zoomOutAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();

    // Step 1: Zoom in controller (starts small -> normal size)
    _zoomInController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _zoomInAnimation = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(parent: _zoomInController, curve: Curves.easeOutBack),
    );

    // Step 2: Zoom out controller (normal size -> zoom big & fade out)
    _zoomOutController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _zoomOutAnimation = Tween<double>(begin: 1.0, end: 15.0).animate(
      CurvedAnimation(parent: _zoomOutController, curve: Curves.easeInOut),
    );

    _opacityAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _zoomOutController, curve: Curves.easeOut),
    );

    // Start zoom-in immediately
     WidgetsBinding.instance.addPostFrameCallback((_) {
    _zoomInController.forward();
  });
    // Wait 2s after zoom-in, then start zoom-out
    Future.delayed(const Duration(milliseconds: 3000), () {
      _zoomOutController.forward();
    });

    // Navigate after full animation
    Future.delayed(const Duration(milliseconds: 3700), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LandingPage()),
      );
    });
  }

  @override
  void dispose() {
    _zoomInController.dispose();
    _zoomOutController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // or your gradient
      body: Center(
        child: AnimatedBuilder(
          animation: Listenable.merge([_zoomInController, _zoomOutController]),
          builder: (context, child) {
            double scale = _zoomInController.isCompleted
                ? _zoomOutAnimation.value
                : _zoomInAnimation.value;
            double opacity = _zoomInController.isCompleted
                ? _opacityAnimation.value
                : 1.0;

            return Opacity(
              opacity: opacity,
              child: Transform.scale(
                scale: scale,
                child: Image.asset(
                  'images/newsnova.png',
                  width: 300,
                ),
              ),
            );
          },
        ),
     ),
  );
  }
}