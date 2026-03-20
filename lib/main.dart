import 'package:flutter/material.dart';
import 'financiamento.dart'; // importe a tela

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Financiamento(), // chama sua tela aqui
    );
  }
}
