import 'package:flutter/material.dart';
import 'screens/login/login_screen.dart';

void main() {
  runApp(const ReclameAquiApp());
}

class ReclameAquiApp extends StatelessWidget {
  const ReclameAquiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reclame Aqui - Professores',
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(), 
          filled: true,
        ),
      ),
      
      home: const LoginScreen(),
      
      routes: {
        '/login': (context) => const LoginScreen(),
       // '/home': (context) => const HomeScreen(),
      },
    );
  }
}