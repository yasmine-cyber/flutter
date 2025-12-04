/*
 chagment de la couleur de l'arriere plan de toute la page
 B1,  2 couleurs :red, blue
 B2,  N Couleurs: 7: 
 B3,  Générer unen couleur Aleatoire /////xxx
 */
import 'dart:math';

import 'package:flutter/material.dart';

class ChangerCouleur extends StatefulWidget {
  const ChangerCouleur({super.key});

  @override
  State<ChangerCouleur> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<ChangerCouleur> {
  Color couleur = Colors.blue;
  List<Color> couleurs = [
    Colors.black,
    Colors.blueGrey,
    Colors.deepOrangeAccent,
    Colors.purpleAccent,
  ];
  int index = 0;

  Color _randomColor() {
    return Color.fromARGB(
      Random().nextInt(256),
      Random().nextInt(256),
      Random().nextInt(256),
      Random().nextInt(256),
    );
    //0..255
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Exemple de Compteur")),
      backgroundColor: couleur,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (couleur == Colors.blue)
                    couleur = Colors.red;
                  else
                    couleur = Colors.blue;
                });
              },
              child: Text("B1"),
            ),
            Padding(padding: EdgeInsets.all(10)),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (index < couleurs.length - 1)
                    index++;
                  else
                    index = 0;

                  couleur = couleurs[index];
                });
              },
              child: Text("B2"),
            ),
            Padding(padding: EdgeInsets.all(10)),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  couleur = _randomColor();
                });
              },
              child: Text("B3"),
            ),
            Padding(padding: EdgeInsets.all(10)),
          ],
        ),
      ),
    );
  }
}
