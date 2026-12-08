import 'package:flutter/material.dart';
import 'package:gene_rator/Pages/number_generator.dart';
class NumberGeneratorApp extends StatelessWidget {
  const NumberGeneratorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Number Generator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const NumberGeneratorPage(),
    );
  }
}
