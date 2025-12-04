import 'package:flutter/material.dart';

void main() {
  var myApp = MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        actions: [
          Icon(Icons.alarm, size: 40, color: Color.fromARGB(255, 255, 255, 255)),
        ],
        title: 
        Text(
          "Votre nom et prénom",
          style: TextStyle(color: Colors.white),
        ),
      
        backgroundColor: const Color.fromRGBO(136, 128, 255, 1),
        centerTitle: true,
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Bouton +
            SizedBox(
              height: 60,
              width: 120,
              child: ElevatedButton(
                onPressed: () {},
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.blue),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                child: Text("+"),
              ),
            ),

            // Espace entre les widgets
            SizedBox(width: 20),

            // Texte au centre
            SizedBox(
              height: 60,
              width: 120,
              child: Center(
                child: Text(
                  "0",
                  style: TextStyle(fontSize: 24),
                ),
              ),
            ),

            // Espace entre les widgets
            SizedBox(width: 20),

            // Bouton -
            SizedBox(
              height: 60,
              width: 120,
              child: ElevatedButton(
                onPressed: () {},
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.blue),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                child: Text("-"),
              ),
            ),
          ],
        ),
      ),
      backgroundColor: const Color.fromARGB(255, 250, 250, 250),
    ),
  );
  runApp(myApp);
}

