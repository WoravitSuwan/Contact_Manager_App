import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/contact_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return ChangeNotifierProvider(
      create: (_) => ContactProvider(),

      child: MaterialApp(

        debugShowCheckedModeBanner: false,

        title: "Contacts",

        theme: ThemeData(

          useMaterial3: true,

          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.red,
            primary: Color(0xffE53935),
            secondary: Color(0xffFF7043),
          ),

          appBarTheme: AppBarTheme(
            backgroundColor: Color(0xffE53935),
            foregroundColor: Colors.white,
          ),

          floatingActionButtonTheme: FloatingActionButtonThemeData(
            backgroundColor: Color(0xffE53935),
          ),

        ),

        home: HomeScreen(),

      ),

    );
  }
}