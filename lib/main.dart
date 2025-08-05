import 'package:flutter/material.dart';
import 'package:putri_project/container/satu.dart';
import 'package:putri_project/container/dua.dart';
import 'package:putri_project/list_view/contohdua.dart';
import 'package:putri_project/list_view/contohsatu.dart';
import 'package:putri_project/list_view/latihan.dart';
import 'package:putri_project/list_view/wisata_screen.dart';
import 'package:putri_project/row_column/col_satu.dart';
import 'package:putri_project/row_column/latihan.dart';
import 'package:putri_project/row_column/row_satu.dart';
import 'package:putri_project/row_column/rowcol.dart';

void main() {
  runApp(const BelajarFlutter());
}

class BelajarFlutter extends StatelessWidget {
  const BelajarFlutter({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: latihanaku(), // Mulai dari ContainerDua
    );
  }
}


class HelloFlutter extends StatelessWidget {
  const HelloFlutter({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.amber,
        title: Text('Belajar Flutter'),
      ),
      body: Center(
        child: Text(
          'Hello Flutter',
          style: TextStyle(
            backgroundColor: Colors.cyan,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}