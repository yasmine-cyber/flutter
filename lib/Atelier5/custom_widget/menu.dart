import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


class Menu extends StatefulWidget {
  const Menu({super.key});

  @override
  State<Menu> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<Menu> {
  @override
  Widget build(BuildContext context) {
    return Drawer(child: ListView(
      children: [

        UserAccountsDrawerHeader(accountName: Text("Yasmine ben Hamed"), accountEmail: Text("benhamedyassmin46@gmail.com"),
         currentAccountPicture:CircleAvatar(backgroundImage:NetworkImage('https://png.pngtree.com/png-clipart/20250117/original/pngtree-account-avatar-user-abstract-circle-background-flat-color-icon-png-image_4965046.png')),
        ),
        ListTile(leading: Icon(Icons.home), title: Text("Acceuil"), onTap: (){Navigator.pushNamed(context, '/acceuil');},),
        Divider(),
        ListTile(leading: Icon(Icons.production_quantity_limits), title: Text("AjouterProduit"), onTap: (){Navigator.pushNamed(context, '/addproduit');},),
        ListTile(leading: Icon(Icons.minimize), title: Text("Duplique Icones"), onTap: (){Navigator.pushNamed(context, '/dupliquerIcons');}, selectedTileColor: Colors.purple[100],),
        ListTile(leading: Icon(Icons.photo), title: Text("changer Image"), onTap: (){Navigator.pushNamed(context, '/addproduit');},),
        Divider(),
        ListTile(leading: Icon(Icons.exit_to_app), title: Text("quitter"), onTap: (){SystemNavigator.pop();},),
        ListTile( title: Text("list View Dynamique"), onTap: (){Navigator.pushNamed(context, '/listviewdynamique');},leading: Icon(Icons.list),),
        ListTile( title: Text("List View From Json File"), onTap: (){Navigator.pushNamed(context, '/listviewfromjsonfile');},leading: Icon(Icons.list),),
        ListTile( title: Text("List View From Api"), onTap: (){Navigator.pushNamed(context, '/listviewfromapi');},leading: Icon(Icons.list),),
      ],
     
    ),);
  }
}