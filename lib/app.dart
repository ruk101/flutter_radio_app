import 'package:flutter/material.dart';
import 'screens/radio_player_screen.dart';
import 'theme/app_theme.dart';

class SupremeRadioApp extends StatelessWidget {
  const SupremeRadioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Supreme Radio',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: AppTheme.appBarTheme,
      ),
      home: const RadioPlayerScreen(),
    );
  }
}
