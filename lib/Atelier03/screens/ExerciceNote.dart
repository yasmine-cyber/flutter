
import 'package:application/Atelier5/custom_widget/menu.dart';
import 'package:flutter/material.dart';
import 'dart:math';

class Changer extends StatefulWidget {
  const Changer({super.key});

  @override
  State<Changer> createState() => _ChangerIconeState();
}

class _ChangerIconeState extends State<Changer> {
  
  List<IconData> ListIcons = [];

  
 IconData _randomIcon() {

    String ch = "0123456789ABCDEF";
    String code = "0XE";
    code = code + ch[Random().nextInt(ch.length)];
    code = code + ch[Random().nextInt(ch.length)];
    code = code + ch[Random().nextInt(ch.length)];
    print("code=$code");
    return IconData (int.parse(code),fontFamily: 'MaterialIcons');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Génération d'icônes aléatoires")),
      drawer: Menu(),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  ListIcons.add(_randomIcon());
                });
              },
              child: const Text("Générer une icône"),
            ),
            const SizedBox(height: 20),

          
            Expanded(
              child: ListIcons.isEmpty
                  ? const Center(
                      child: Text(
                        "Aucune icône pour l’instant ",
                        style: TextStyle(fontSize: 16),
                      ),
                    )
                  : GridView.builder(
                      itemCount:ListIcons.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4, 
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      itemBuilder: (context, index) {
                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            ListIcons[index],
                            color: Colors.blue.shade800,
                            size: 40,
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );}}