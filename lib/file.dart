import 'package:flutter/material.dart';

class jas extends StatefulWidget {
  const jas({Key? key}) : super(key: key);

  @override
  State<jas> createState() => _jasState();
}

class _jasState extends State<jas> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Bienvenue"),
      ),
      body: Container(
        decoration: BoxDecoration(image: DecorationImage(image: AssetImage("assets/img/image1.jpg"), fit: BoxFit.cover)),
        child: Center(
          child: ElevatedButton(
            onPressed: () {
              setState(() {
                print("Bouton appuyé");
              });
            },
            child: Text("Press Me"),
          ),
        ),
      ),
    );
  }
}