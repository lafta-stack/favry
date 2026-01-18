import 'package:flutter/material.dart';
import 'pages/main_tab_page.dart';

void main() {
  runApp(const FavryApp());
}

class FavryApp extends StatelessWidget {
  const FavryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Favry',
      theme: ThemeData(useMaterial3: true),
      home: const MainTabPage(),
    );
  }
}
