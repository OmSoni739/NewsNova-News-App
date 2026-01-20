import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:provider/provider.dart';
import 'package:NewsNova/pages/signup.dart';
import 'package:NewsNova/pages/text_animation.dart';
import 'package:NewsNova/pages/home.dart';
import 'package:NewsNova/admin/admin_dashboard.dart';
import 'package:NewsNova/providers/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase Setup
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyDaSzjw7Sp7c-w7QDVnjHMJhhYfxibEdTc",
      authDomain: "newsnova-73689.firebaseapp.com",
      projectId: "newsnova-73689",
      storageBucket: "newsnova-73689.firebasestorage.app",
      messagingSenderId: "124314939161",
      appId: "1:124314939161:android:5ae7a799d588e717c95f88",
    ),
  );

  // ✅ (Optional) Initialize Analytics safely
  try {
    FirebaseAnalytics analytics = FirebaseAnalytics.instance;
    await analytics.logEvent(
      name: 'app_start',
      parameters: {'version': '1.0.0'},
    );
  } catch (e) {
    debugPrint("⚠️ Firebase Analytics init error: $e");
  }

  // Wrap app with provider(s)
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<ThemeProvider>(create: (_) => ThemeProvider()),
        // add other providers here if needed
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Read theme provider
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      title: 'NewsNova',
      debugShowCheckedModeBanner: false,
      // Light theme
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Colors.red,
        scaffoldBackgroundColor: const Color(0xFFF7F2F7),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
          elevation: 0,
        ),
        cardColor: Colors.white,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // Dark theme
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.redAccent,
        scaffoldBackgroundColor: const Color(0xFF121212),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E1E1E),
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          elevation: 0,
        ),
        cardColor: const Color(0xFF1F1F1F),
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple, brightness: Brightness.dark),
      ),
      // This picks theme based on provider
      themeMode: themeProvider.mode,
      // Keep your splash as home (it likely navigates to AuthGate or Home)
      home: const TextSplashScreen(),
      // Optionally you can declare routes here...
    );
  }
}

/// ✅ AuthGate: decides if user goes to admin, user, or signup
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // 🕓 Still checking Firebase Auth
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // 🚪 No user logged in
        if (!snapshot.hasData) {
          return const SignUpPage();
        }

        final user = snapshot.data!;
        debugPrint("✅ Logged in as: ${user.email}");

        // 👑 Admin email check
        if (user.email != null &&
            user.email!.toLowerCase().trim() == "admin@newsnova.com") {
          return const AdminDashboard();
        }

        // 👤 Normal user
        return const Home();
      },
    );
  }
}
