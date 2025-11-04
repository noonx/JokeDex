import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/home_page.dart';
import 'package:flutter/services.dart';


void main() {
  runApp(const Jokedex());
  HapticFeedback.heavyImpact();
}

class Jokedex extends StatelessWidget {
  const Jokedex({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JokeDex',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        primaryColor: Colors.orange,
        brightness: Brightness.light,
        colorScheme: ColorScheme.light(
          primary: Colors.orange,
          secondary: Colors.orange,
        ),
        textTheme: GoogleFonts.instrumentSansTextTheme(),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 2,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
          ),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
        ),
      ),
      darkTheme: ThemeData(
        primarySwatch: Colors.orange,
        primaryColor: Colors.orange[800],
        brightness: Brightness.dark,
        colorScheme: ColorScheme.dark(
          primary: Colors.orange[800]!,
          secondary: Colors.orange[800]!,
        ),
        textTheme: GoogleFonts.instrumentSansTextTheme(
          ThemeData.dark().textTheme,
        ),
        cardTheme: CardThemeData(
          color: Colors.grey[850],
          elevation: 2,
        ),
        scaffoldBackgroundColor: Colors.grey[900],
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange[800],
            foregroundColor: Colors.white,
          ),
        ),
        iconTheme: IconThemeData(
          color: Colors.white,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.grey[850],
          foregroundColor: Colors.white,
        ),
      ),
      themeMode: ThemeMode.system,
      home: const HomePage(),
    );
  }
}