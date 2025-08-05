import 'package:flutter/material.dart';

class Detail extends StatelessWidget {
  final String nama;
  final int points;
  final String image;
  final String bio;
  final String level;
  final String zodiak;

  const Detail({
    super.key,
    required this.nama,
    required this.points,
    required this.image,
    required this.bio,
    required this.level,
    required this.zodiak,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile Detail")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage(image),
            ),
            const SizedBox(height: 20),
            Text(nama, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("Points: $points"),
            const SizedBox(height: 10),
            Text("Level: $level"),
            const SizedBox(height: 10),
            Text("Zodiak: $zodiak"),
            const SizedBox(height: 20),
            Text("Bio: $bio", textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}