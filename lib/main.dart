
import 'package:flutter/material.dart';
import 'package:x_o_game/ui/xo_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        XoScreen.routeName: (_) => XoScreen(),
      },
      initialRoute: XoScreen.routeName,
    );
  }
}
