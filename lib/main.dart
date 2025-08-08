import 'package:flutter/material.dart';
import 'pages/lista_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'migracion_20231075',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ListaPage(),
    );
  }
}
