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
        appBar: AppBar(title: const Text("Percobaan SizedBox")),
        body: Row(
          children: [
            kotak(Colors.amber),
            const SizedBox(width: 25), // jarak tetap 25 piksel
            SizedBox(
              width: 100,
              height: 100,
              child: kotak(Colors.green), // kotak hijau dibungkus SizedBox
            ),
            const SizedBox(width: 25),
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
