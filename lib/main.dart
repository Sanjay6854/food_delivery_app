import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:food/Login_Screen.dart';
import 'package:food/providers/auth_provider.dart';
import 'package:food/providers/cart_provider.dart';
import 'package:food/splash_screen.dart';
import 'package:provider/provider.dart';
import 'package:food/homescreen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  kIsWeb
      ? await Firebase.initializeApp(
    options: const FirebaseOptions(
        apiKey: "AIzaSyCqLqCBRRTgAJ5KPFqgbsXJKEQEmQBY1cA",
        authDomain: "my-food-app-b9330.firebaseapp.com",
        projectId: "my-food-app-b9330",
        storageBucket: "my-food-app-b9330.firebasestorage.app",
        messagingSenderId: "882294018402",
        appId: "1:882294018402:web:1741305c15e240b0a0dc3b",
        measurementId: "G-0DL6FES2JM"
    ),
  )
      : await Firebase.initializeApp();

  runApp(
    MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => CartProvider()),
    ],
    child: const MyApp(),
  ),);
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthProvider(),
      child: MaterialApp(
        title: "food",
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/': (context) => SplashScreen(),
          '/LoginScreen': (context) => LoginScreen(),

        },
        builder: EasyLoading.init(),
      ),
    );
  }
}

