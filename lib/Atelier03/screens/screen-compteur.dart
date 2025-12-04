
import 'package:flutter/material.dart';
import 'dart:math';

class  ChangerIcone extends StatefulWidget {
  const ChangerIcone({super.key});

  @override
   State<ChangerIcone> createState() => _ChangerState();
}

class _ChangerState extends State<ChangerIcone> {
  IconData icone = Icons.thumb_up; //nom icone

  List<IconData> icones = [
    Icons.diversity_3_outlined,
    Icons.add,
    Icons.multiple_stop_sharp,
  ];
  int index = 0;

  IconData _randomIcon() {
    //code icon0XE
    //taille de 6caracteres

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
      appBar: AppBar(title: Text("Exemple de Compteur")),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icone, size:80, color: Colors.red),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (icone == Icons.thumb_up)
                    icone = Icons.thumb_down;
                  else
                    icone = Icons.thumb_up;
                });
              },
              child: Text("B1"),
            ),
            Padding(padding: EdgeInsets.all(10)),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (index < icones.length - 1)
                    index++;
                  else
                    index = 0;

                  icone = icones[index];
                });
              },
              child: Text("B2"),
            ),
            Padding(padding: EdgeInsets.all(10)),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  icone =_randomIcon();
                });
              },
              child: Text("B3"),
            ),
            Padding(padding: EdgeInsets.all(10)),

            Container(
               height:MediaQuery.sizeOf(context).width * 0.5,
                width:MediaQuery.sizeOf(context).height * 0.5,
                
              child: Image.asset(          
                "img/image1.jpeg", fit: BoxFit.cover,),
            ),
          ],
        ),
      ),
    );
  }
}

