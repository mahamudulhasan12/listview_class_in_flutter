import 'package:flutter/material.dart';
import 'package:listview_use/listview.dart';
import 'package:listview_use/listview_builder.dart';
import 'package:listview_use/listview_separated.dart';

import 'listview_custom.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomepaeState();
}

class _HomepaeState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("All ListView Button"),
      ),
      body:Padding(
        padding: EdgeInsetsGeometry.all(10),
        child: ListView(

          children: [
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>ListViewScreen()));
            }, child: Text("ListVeiw")),
            SizedBox(height: 10,),
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>ListViewBuilderScreen()));
            }, child: Text("Builder")),
            SizedBox(height: 10,),
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>LsitViewCustom()));
            }, child: Text("Custom")),
            SizedBox(height: 10,),
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>ListViewSeparated()));
            }, child: Text("Separated")),
          ],
        ),
      ),
    );
  }
}
