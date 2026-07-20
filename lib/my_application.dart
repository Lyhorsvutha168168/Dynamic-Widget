import 'package:flutter/material.dart';
import 'package:flutter_mobile_app/screens/column_screen.dart';
import 'package:flutter_mobile_app/screens/container_screen.dart';
import 'package:flutter_mobile_app/screens/grid_view_screen.dart';
import 'package:flutter_mobile_app/screens/home_screen.dart';
import 'package:flutter_mobile_app/screens/row_screen.dart';

class MyApplication extends StatelessWidget{
  const MyApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "BBU Mobile App",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
        ),
        useMaterial3: true
      ),
      home: GridViewScreen(),
    );
  }
}