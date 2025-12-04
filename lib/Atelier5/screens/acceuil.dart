import 'package:application/Atelier5/custom_widget/menu.dart';
import 'package:flutter/material.dart';

class Acceuil extends StatelessWidget {
  const Acceuil ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:Text("Acceuil")),
      drawer: Menu(),
      body:   Center(child:Text("welcome", style: TextStyle(fontSize: 40, color: Colors.purple)),)
    );
   
  }
}