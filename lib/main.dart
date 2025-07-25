import 'package:explorersdials1/OnboardingScreen/OnboardingScreen.dart' show OnboardingScreen;
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'Cart Screen/ChangeNotifier.dart';
import 'Rating and Reviews/ReviewProvider.dart';
import 'SplashScreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp();
    print("🔥 Firebase initialized successfully");
  } catch (e) {
    print("❌ Firebase init error: $e");
  }

  final prefs = await SharedPreferences.getInstance();
  final seenOnboarding = prefs.getBool('seenOnboarding') ?? false;

  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => CartProvider()),
      ChangeNotifierProvider(create: (_) => ReviewProvider()),
    ],
    child: MyApp(showOnboarding: !seenOnboarding),
  ));
}

class MyApp extends StatelessWidget {
  final bool showOnboarding;
  const MyApp({required this.showOnboarding, super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Splash Demo',
      debugShowCheckedModeBanner: false,
      home: showOnboarding
          ? OnboardingScreen(
        onFinish: () async {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setBool('seenOnboarding', true);
          Navigator.pushReplacement(
              context, MaterialPageRoute(builder: (_) => SplashScreen()));
        },
      )
          : SplashScreen(),
    );
  }
}
