import 'package:flutter/material.dart';

void main() {
  var myApp = MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        title: Text("Exemple de GridView"),
        backgroundColor: Colors.yellow,
        centerTitle: true,
      ),
      body: GridView.count(
        crossAxisCount: 3,
        mainAxisSpacing: 6,
        crossAxisSpacing: 6,
        children: List.generate(20, (index) {
          return Container(
            color: Colors.blue,
            child: Center(
              child: Text(
                "Element n° $index",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          );
        }),
      ),
    ),
  );

  runApp(myApp);
}
