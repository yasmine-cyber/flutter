import 'package:flutter/material.dart';

class ListViewDynamique extends StatefulWidget {
  const ListViewDynamique ({super.key});

  @override
  State<ListViewDynamique> createState() => _ListViewDynamiqueState();
}

class _ListViewDynamiqueState extends State<ListViewDynamique> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: Text("list view dynamique"),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        scrollDirection: Axis.vertical,
        itemCount: 20,
        itemBuilder: (BuildContext, index ) {
        return Card(
          margin: EdgeInsets.only(left: 20, right:20, top:10),
          color:Colors.cyan[100],
          child: ListTile(
            title: Text("Article ${index+1}"),
            subtitle :Text("Details Article ${index+1}"),
            trailing: Icon(Icons.production_quantity_limits),
            onTap:(){},
          
          ),
        );},),
    );
  }
}
