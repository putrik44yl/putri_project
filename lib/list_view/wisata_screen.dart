import 'package:flutter/material.dart';
import 'package:putri_project/list_view/detailwisata.dart';
import 'package:putri_project/main_layout.dart';

class WisataScreen extends StatelessWidget {
  WisataScreen({super.key});

  //DATA
  final List<Map<String, dynamic>> wisataData = [
    {
      "nama": "Yagami Light",
      "kota": "Death Note",
      "image": "images/lightt.jpg",
      "desc": "op coy",
    },
    {
      "nama": "L Lawliet",
      "kota": "Death Note",
      "image": "images/L.jpg",
      "desc": "op coy",
    },
    {
      "nama": "Amane Misa",
      "kota": "Death Note",
      "image": "images/amane.jpg",
      "desc": "kebantu mata",
    },
    {
      "nama": "Near",
      "kota": "Death Note",
      "image": "images/near.jpg",
      "desc": "cerdas kits",
    },
    {
      "nama": "Mello",
      "kota": "Death Note",
      "image": "images/mello.jpg",
      "desc": "cek outfit",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple, Colors.pink, Colors.orangeAccent],
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
          ),
        ),
        child: ListView.builder(
          itemCount: wisataData.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) => DetailwisataScreen(
                          nama: wisataData[index]["nama"],
                          kota: wisataData[index]["kota"],
                          image: wisataData[index]["image"],
                          desc: wisataData[index]["desc"],
                        ),
                  ),
                );
              },
              child: Container(
                alignment: Alignment.bottomLeft,
                height: 200,
                margin: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: AssetImage("${wisataData[index]["image"]}"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.black,
                  ),
                  child: Text(
                    "${wisataData[index]["nama"]} - ${wisataData[index]["kota"]}",
                    textAlign: TextAlign.justify,
                    style: TextStyle(fontSize: 14, color: Colors.white),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
