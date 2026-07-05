import 'package:flutter/material.dart';


class LsitViewCustom extends StatelessWidget {
  LsitViewCustom({super.key});

  final List<Map<String, String>> users = [
    {
      "name": "Mahamdul Hasan",
      "subname": "Online",
      "telling": "View Product",
    },
    {
      "name": "Rakib Hasan",
      "subname": "Offline",
      "telling": "View Product",
    },
    {
      "name": "Nusrat Jahan",
      "subname": "Busy",
      "telling": "View Product",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ListView.custom"),
      ),
      body: ListView.custom(
        childrenDelegate: SliverChildBuilderDelegate(
              (context, index) {
            return ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.person),
              ),
              title: Text(users[index]["name"]!),
              subtitle: Text(users[index]["subname"]!),
              trailing: Text(users[index]["telling"]!),
            );
          },
          childCount: users.length,
        ),
      ),
    );
  }
}
