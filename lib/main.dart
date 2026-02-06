import 'package:flutter/material.dart';
import 'package:fleet_tracker/pages/home_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rastreamento de Frotas',
      theme: ThemeData(primarySwatch: Colors.blue),
      // Define a home para a HomePage
      home: const HomePage(),
    );
  }
}
