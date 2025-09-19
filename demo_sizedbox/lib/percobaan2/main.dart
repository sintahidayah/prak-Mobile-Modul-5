import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Percobaan Spacer")),
        body: Row(
          children: [
            kotak(Colors.amber),
            const Spacer(flex: 1), // jarak kecil
            kotak(Colors.green),
            const Spacer(flex: 2), // jarak lebih besar
            kotak(Colors.blue),
          ],
        ),
      ),
    );
  }

  Widget kotak(Color warna) {
    return Container(width: 50, height: 50, color: warna);
  }
}
