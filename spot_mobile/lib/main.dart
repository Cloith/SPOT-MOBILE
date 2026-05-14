import 'package:flutter/material.dart';
import 'package:spot_mobile/simple_button.dart';


void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: "Inter", useMaterial3: true,),
      home: const SimpleButton(),
    );
  }
}


