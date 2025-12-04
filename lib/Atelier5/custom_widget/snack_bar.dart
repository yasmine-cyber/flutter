import 'package:flutter/material.dart';

// ✅ Fonction pour créer une Snackbar personnalisée
SnackBar MySnackbar(String message) {
  return SnackBar(
    content: Text(message),
    backgroundColor: Colors.green,
    duration: const Duration(seconds: 2),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(58),
    ),
    action: SnackBarAction(
      label: "Fermer",
      textColor: Colors.white,
      onPressed: () {},
    ),
  );
}


 creerAlertDialog(BuildContext context, String titre, String contenu) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(titre),
        content: Text(contenu),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text("OK"),
          ),
        ],
      );
    },
  );
}
