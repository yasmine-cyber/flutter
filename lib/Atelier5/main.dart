
import 'package:application/Atelier5/screens/list_view_dynamique.dart';
import 'package:application/Atelier5/screens/list_view_from_api.dart';
import 'package:application/Atelier5/screens/list_view_from_json_file.dart';
import 'package:application/Atelier5/formulaire_add_produit.dart';
import 'package:application/Atelier5/screens/acceuil.dart';
import 'package:flutter/material.dart';
import 'package:application/Atelier03/screens/ExerciceNote.dart';

 void main(){  
  
  runApp(MaterialApp(
    routes:{
      "/acceuil":(BuildContext context)=>Acceuil() ,
      "/addproduit":(BuildContext context)=>FormProduitAdd(),
      "/dupliquerIcons":(BuildContext context)=>Changer(),
      //"/changerImage":(BuildContext context)=>Changer(),
      "/listviewdynamique":(BuildContext context)=>ListViewDynamique(),
      "/listviewfromjsonfile":(BuildContext context)=>ListViewFromJsonFile(),
      "/listviewfromapi":(BuildContext context)=>ListViewJsonApi(),

    },
    initialRoute: '/acceuil',
    home:FormProduitAdd()));
}
