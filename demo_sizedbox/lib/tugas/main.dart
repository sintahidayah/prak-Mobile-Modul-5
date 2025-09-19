import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      home: Scaffold(
        appBar: AppBar(title: const Text("Sedang memutar"), centerTitle: true),
        body: Center(
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.album, size: 100, color: Colors.blueAccent),
                  const SizedBox(height: 16),

                  // Judul, artis di kiri - Like di kanan
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Kolom kiri (judul + artis)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "Ready to Love",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text("SEVENTEEN", style: TextStyle(fontSize: 16)),
                        ],
                      ),

                      const Spacer(), // dorong tombol ke kanan
                      // Tombol Like
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: Icon(Icons.favorite_border),
                        label: Text("Like"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
