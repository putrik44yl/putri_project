import 'package:flutter/material.dart';
import 'package:putri_project/main_layout.dart';

class ListItem {
  final Color color;
  final String text;

  ListItem(this.color, this.text);
}

class ListViewEmpat extends StatelessWidget {
  const ListViewEmpat({super.key});

  static final List<ListItem> itemList = [
    ListItem(Colors.red, 'Partai Banteng'),
    ListItem(Colors.green, 'Partai Kabah'),
    ListItem(Colors.blue, 'Partai Horeg'),
  ];

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: 'List Partai',
      body: ListView.separated(
        itemCount: itemList.length,
        itemBuilder: (context, index) {
          final item = itemList[index];
          return Container(
            margin: const EdgeInsets.all(10),
            width: 200,
            height: 200,
            color: item.color,
            child: Center(
              child: Text(
                item.text,
                style: const TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          );
        },
        separatorBuilder: (context, index) => const SizedBox(height: 10),
      ),
    );
  }
}