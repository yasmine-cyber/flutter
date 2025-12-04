import 'package:application/Atelier5/custom_widget/custom_edit_text.dart';
import 'package:application/Atelier5/custom_widget/menu.dart';
import 'package:application/Atelier5/custom_widget/snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

class FormProduitAdd extends StatefulWidget {
  const FormProduitAdd({super.key});

  @override
  State<FormProduitAdd> createState() => _FormProduitAddState();
}

class _FormProduitAddState extends State<FormProduitAdd> {
  final _formkey = GlobalKey<FormState>();

  String? codeArticle;
  String? libelleArticle;
  String? quantiteArticle;
  bool checked = false;

  final alertStyle = AlertStyle(     animationType: AnimationType.fromTop,     isCloseButton: false,     isOverlayTapDismiss: false,    
   descStyle: const TextStyle(fontWeight: FontWeight.bold),     
   animationDuration: const Duration(milliseconds: 400),    
    alertBorder: RoundedRectangleBorder(       borderRadius: BorderRadius.circular(10.0), 
          side: const BorderSide(color: Colors.grey),     ),  
             titleStyle: const TextStyle(       color: Colors.red,     ),   );  
               void _showInfoAlert(BuildContext context) {     Alert(       context: context,   
                   style: alertStyle,    
                      type: AlertType.info,
                             title: "Produit enregistré !",       
                             desc: "Flutter is more awesome with RFlutter Alert.",      
                              buttons: [         DialogButton(          
                                 onPressed: () => Navigator.pop(context),   
                                         color: const Color.fromRGBO(0, 179, 134, 1.0), 
                                                   radius: BorderRadius.circular(0.0),            
                                                   child: const Text("COOL",             
                                                   style: TextStyle(color: Colors.white, fontSize: 20),),) ],).show();   }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ajout d'un produit"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      drawer: Menu(),
      body: Form(
        autovalidateMode: AutovalidateMode.onUserInteraction,
        key: _formkey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ✅ les champs du formulaire
              CustomEditText(
                label: "Code Article",
                hint: "Donner code Article",
                validation: (String? value) {
                  if (value == null || value.isEmpty) {
                    return "Veuillez saisir le code article";
                  }
                  return null;
                },
                onSaved: (value) => codeArticle = value,
              ),
              CustomEditText(
                label: "Libellé Article",
                hint: "Donner libellé Article",
                validation: (String? value) {
                  if (value == null || value.isEmpty) {
                    return "Veuillez saisir le libellé";
                  }
                  return null;
                },
                onSaved: (value) => libelleArticle = value,
              ),
              CustomEditText(
                label: "Quantité Article",
                hint: "Donner Quantité Article",
                validation: (String? value) {
                  if (value == null || value.isEmpty) {
                    return "Veuillez saisir la quantité";
                  }
                  return null;
                },
                onSaved: (value) => quantiteArticle = value,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20.0, top: 8.0),
                child: CheckboxListTile(
                  title: const Text("Produit livrable"),
                  subtitle: const Text(
                      "Le produit sera livré sur commande en ligne"),
                  value: checked,
                  activeColor: Colors.blue,
                  onChanged: (value) {
                    setState(() {
                      checked = value!;
                    });
                    print("produit livrable=$checked");
                  },
                ),
              ),
              const SizedBox(height: 16),

              // ✅ les boutons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    style: const ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.green),
                    ),
                    onPressed: () {
                      if (_formkey.currentState!.validate()) {
                        _formkey.currentState!.save();

                        print("Code : $codeArticle");
                        print("Libellé : $libelleArticle");
                        print("Quantité : $quantiteArticle");

                        ScaffoldMessenger.of(context).showSnackBar(
                          MySnackbar("Produit enregistré avec succès !"),
                        );

                        _showInfoAlert(context);
                      } else {
                        creerAlertDialog(
                          context,
                          "Erreur détectée",
                          "Veuillez saisir tous les champs",
                        );
                      }
                    },
                    child: const Text(
                      "Enregistrer",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  ElevatedButton(
                    style: const ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.red),
                    ),
                    onPressed: () {
                      _formkey.currentState!.reset();
                    },
                    child: const Text(
                      "Annuler",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
