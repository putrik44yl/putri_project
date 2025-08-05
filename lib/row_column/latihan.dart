import 'package:flutter/material.dart';
import 'package:putri_project/main_layout.dart';

class Latihan extends StatelessWidget {
  const Latihan({super.key});

  @override
  Widget build(BuildContext context) {
    const imageUrl =
      'https://images.squarespace-cdn.com/content/5b0dd7581aef1d319395b854/24d7ee6b-838a-42d9-920e-a1886e2e3377/unnamed+%2850%29.jpg?format=1500w&content-type=image%2Fjpeg';
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Fav Artis Guwa"),
        backgroundColor: Colors.pink,
      ),
      backgroundColor: const Color(0xFFF5F3F4),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'fav guwa',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'artis',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 20),

                // Gambar 1 (besar di atas)
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network('https://variety.com/wp-content/uploads/2024/12/Laufey-Variety-Hitmakres.jpg?w=1000&h=667&crop=1'),
                ),
                const SizedBox(height: 16),

                // Gambar 2 dan 3 (berdampingan)
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network('https://fearlessrecords.com/wp-content/uploads/2024/04/158a5578-edit-1-2-e1713548317723.jpeg'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqxejK4rYkleoDAKwfpiGl8gxqL1-4czdLbQ&s'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // 3 gambar
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network('https://fearlessrecords.com/wp-content/uploads/2024/04/158a5578-edit-1-2-e1713548317723.jpeg'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network('https://images.squarespace-cdn.com/content/5b0dd7581aef1d319395b854/24d7ee6b-838a-42d9-920e-a1886e2e3377/unnamed+%2850%29.jpg?format=1500w&content-type=image%2Fjpeg'),
                      ),
                    ),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqxejK4rYkleoDAKwfpiGl8gxqL1-4czdLbQ&s'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),


              ],
            ),
          ),
        ),
      ),
    );
  }
}