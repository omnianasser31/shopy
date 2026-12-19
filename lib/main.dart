import 'package:flutter/material.dart';
import 'app.dart';

void main() => runApp(const ShopyApp());

class ShopyApp extends StatelessWidget {
  const ShopyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Shopy',
        theme: ThemeData(fontFamily: 'Roboto', useMaterial3: true),
        home: const ShopyShop(),
      );
}
