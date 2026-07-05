import 'package:flutter/material.dart';

class ListViewBuilderScreen extends StatefulWidget {
  const ListViewBuilderScreen({super.key});

  @override
  State<ListViewBuilderScreen> createState() => _ListViewBuilderScreenState();
}

class _ListViewBuilderScreenState extends State<ListViewBuilderScreen> {
  List<Map<String, String>> users = [
    {
      "name": "Mahamdul Hasan",
      "subname": "Online",
      "telling": "View Product"
    },
    {
      "name": "Rakib Hasan",
      "subname": "Offline",
      "telling": "View Product"
    },
    {
      "name": "Nusrat Jahan",
      "subname": "Online",
      "telling": "View Product"
    },
    {
      "name": "Sakib Ahmed",
      "subname": "Busy",
      "telling": "View Product"
    },
    {
      "name": "Tanvir Islam",
      "subname": "Online",
      "telling": "View Product"
    },
    {
      "name": "Mehedi Hasan",
      "subname": "Offline",
      "telling": "View Product"
    },
    {
      "name": "Jannatul Ferdous",
      "subname": "Online",
      "telling": "View Product"
    },
    {
      "name": "Rifat Hossain",
      "subname": "Away",
      "telling": "View Product"
    },
    {
      "name": "Shakil Khan",
      "subname": "Online",
      "telling": "View Product"
    },
    {
      "name": "Sumaiya Akter",
      "subname": "Offline",
      "telling": "View Product"
    },
    {
      "name": "Nayeem Islam",
      "subname": "Busy",
      "telling": "View Product"
    },
    {
      "name": "Farzana Rahman",
      "subname": "Online",
      "telling": "View Product"
    },
    {
      "name": "Hasibul Islam",
      "subname": "Offline",
      "telling": "View Product"
    },
    {
      "name": "Mim Akter",
      "subname": "Online",
      "telling": "View Product"
    },
    {
      "name": "Sabbir Ahmed",
      "subname": "Away",
      "telling": "View Product"
    },
    {
      "name": "Nadia Islam",
      "subname": "Online",
      "telling": "View Product"
    },
    {
      "name": "Arif Hossain",
      "subname": "Offline",
      "telling": "View Product"
    },
    {
      "name": "Sadia Khan",
      "subname": "Busy",
      "telling": "View Product"
    },
    {
      "name": "Imran Hossain",
      "subname": "Online",
      "telling": "View Product"
    },
    {
      "name": "Ayesha Akter",
      "subname": "Offline",
      "telling": "View Product"
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ListView Builder",style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
        ),),
      ),
      body: ListView.builder(

        itemCount: users.length,

        itemBuilder: (BuildContext context , index){
          return Padding(
            padding: const EdgeInsets.all(5),
            child: Container(
              height: 100,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.blue[200],
              ),
              alignment: Alignment.center,
              child: ListTile(
                leading: CircleAvatar(
                  radius: 30,
                  child: Icon(Icons.person,size: 30,),
                ),
                title: Text("${users[index]["name"]}",style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black
                ),),
                subtitle:Text("${users[index]["subname"]}",style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.black
                ),) ,
                trailing: Text("${users[index]["telling"]}",style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black
                ),),
              ),
            ),
          );
        },
      ),
    );
  }
}
