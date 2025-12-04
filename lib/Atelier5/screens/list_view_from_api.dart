import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:application/Atelier5/models/ToDo.dart';

class ListViewJsonApi extends StatefulWidget {
  const ListViewJsonApi({super.key});

  @override
  State<ListViewJsonApi> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<ListViewJsonApi> {
  List<ToDo> listToDo = [];

  Future<void> getlistToDo() async {
    //installation package Http:
    // flutter pub add http

    List<ToDo> listetmp = [];
    final reponse = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/todos'),
    );
    if (reponse.statusCode == 200) {
      List<dynamic> jsonList = jsonDecode(reponse.body);
      listetmp = jsonList.map((json) => ToDo.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load TODOs');
    }
    setState(() {
      listToDo = listetmp;
    });
  }

  @override
  void initState() {
    super.initState();
    print("CHargement Data ....");
    getlistToDo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Liste des taches.."),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: listToDo.length,
        itemBuilder: (context, index) => Card(
          margin: EdgeInsets.only(left: 20, right: 20, bottom: 10),
          color: Color.fromARGB(
            Random().nextInt(256),
            Random().nextInt(256),
            Random().nextInt(256),
            Random().nextInt(256),
          ),
          child: ListTile(
            title: Text(
              "Id ToDO= " +
                  listToDo[index].id.toString() +
                  "Title = " +
                  listToDo[index].title,
            ),
            subtitle: Text("status: " + listToDo[index].completed.toString()),
            leading: Icon(Icons.production_quantity_limits),
          ),
        ),
      ),
    );
  }
}

//il faut changer les noms et les routes 
