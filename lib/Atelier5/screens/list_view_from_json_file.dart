import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ListViewFromJsonFile extends StatefulWidget {
  const ListViewFromJsonFile({super.key});

  @override
  State<ListViewFromJsonFile> createState() => _ListViewFromJsonFileState();
}

class _ListViewFromJsonFileState extends State<ListViewFromJsonFile> {
  @override
  List<dynamic> listArticle=[];
   Future<void> getArticleFromJson ()async{
   String data= await rootBundle.loadString("/data/list_articles.json");

   print(data);
   List<dynamic> res=jsonDecode(data);
   setState(() {
     listArticle=res; 
   });
  }
  @override 
  void initState() {
    super.initState();
    getArticleFromJson();
    
  }
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: Text("list view from api"),
        backgroundColor: Colors.blue,
      ),
      body:  ListView.builder(
        scrollDirection: Axis.vertical,
        itemCount: listArticle.length,
        itemBuilder: (BuildContext, index ) {
        return Card(
          margin: EdgeInsets.only(left: 20, right:20, top:10),
          color:Colors.cyan[100],
          child: ListTile(
            title: Text("code article: "+ listArticle[index]["code"]+"libellé :"+ listArticle[index]["libellé"]),
            subtitle :Text( "quantité article" +listArticle[index]["quantité"].toString()),
            trailing: Icon(Icons.production_quantity_limits),
            onTap:(){},
          
          ),
        );},),
    );
  }
}