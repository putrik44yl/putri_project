import 'package:putri_project/list_view/latihandetail.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';// import screen detail

class latihanaku extends StatelessWidget {
  latihanaku({super.key});  

  final List<Map<String, dynamic>> userList = [
    {
      "nama": "amane",
      "points": 9999,
      "image": "images/misa.jpg",
      "bio": "Seorang petualang sejati.",
      "level": "Gold",
      "zodiak": "Aries"
    },
    {
      "nama": "Mikami",
      "points": 950,
      "image": "images/cihuy.jpg",
      "bio": "Pecinta alam dan kopi.",
      "level": "Silver",
      "zodiak": "Taurus"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("User List")),
      body: ListView.builder(
        itemCount: userList.length,
        itemBuilder: (context, index) {
          final user = userList[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage(user["image"]),
              ),
              title: Text(user["nama"]),
              subtitle: Text("Points: ${user["points"]}"),
              trailing: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Detail(
                        nama: user["nama"],
                        points: user["points"],
                        image: user["image"],
                        bio: user["bio"],
                        level: user["level"],
                        zodiak: user["zodiak"],

                      ),
                    ),
                  );
                },
                child: const Text("Detail"),
              ),
            ),
          );
        },
      ),
    );
  }
}