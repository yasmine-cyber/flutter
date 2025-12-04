import 'package:flutter/material.dart';

void main() {
  var myApp = MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        title: Text("My First App", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 136, 128, 255),
        centerTitle: true,
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            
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
                child: Text("B1"),
              ),
            ),

           Expanded( child:
            Icon(Icons.ac_unit, size: 40, color: const Color.fromARGB(255, 243, 37, 33)),
            flex:3,
            ),

           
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
                child: Text("B2"),
              ),
            ),

          Expanded(child:
            Icon(Icons.add_circle, size: 40, color: const Color.fromARGB(255, 54, 244, 111)),
            flex:2),

              
            SizedBox(
              height: 60,
              width: 150,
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
                child: Text("B3"),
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
