import 'package:flutter/material.dart';

void main(){

  var myApp = MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        title: Text("My First App", style: TextStyle(color: Colors.white)),
        backgroundColor:  Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {},
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.blue),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(0),
                  ),
                ),
              ),
              child: Text("Button 1"),
            ),
            Icon(Icons.ac_unit, size: 50, color: Colors.blue),

            // Button 2 with fixed height & width
            SizedBox(
              height: 100,
              width: 150,
              child: ElevatedButton(
                onPressed: () {},
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.blue),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(0),
                    ),
                  ),
                ),
                child: Text("Button 2"),
              ),
            ),

            // Padding fixed
            Padding(padding: EdgeInsets.only(top: 50)),

            ElevatedButton(
              onPressed: () {print("click sur B3");},
              
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.blue),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(0),
                  ),
                ),
              ),
              child: Text("Very long button"),
            ),
          ],
        ),
      ),
      backgroundColor: const Color.fromARGB(255, 250, 250, 250),
    ),
  );
  runApp(myApp);
}
