import 'package:flutter/material.dart';


class ListViewSeparated extends StatelessWidget {
  ListViewSeparated({super.key});

  final List<String> names = [
    "Mahamdul Hasan",
    "Rakib Hasan",
    "Nusrat Jahan",
    "Sakib Ahmed",
    "Tanvir Islam",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ListView.separated")),
      body: ListView.separated(
        itemCount: names.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const CircleAvatar(
              child: Icon(Icons.person),
            ),
            title: Text(names[index]),
          );
        },
        separatorBuilder: (context, index) {
          return const Divider(
            thickness: 1,
            color: Colors.grey,
          );
        },
      ),
    );
  }
}