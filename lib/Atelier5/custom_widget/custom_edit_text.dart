import 'package:flutter/material.dart';

class CustomEditText extends StatelessWidget {
  final String hint;
  final String label;
  final String? Function(String?)? validation;
  final void Function(String?)? onSaved;

  const CustomEditText({
    required this.label,
    required this.hint,
    required this.validation,
    this.onSaved,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
      child: TextFormField(
        style: const TextStyle(
          color: Color.fromARGB(255, 1, 5, 8),
          fontWeight: FontWeight.bold,
        ),
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          suffixIcon: const Icon(Icons.numbers),
          label: Text(label),
          labelStyle: const TextStyle(
            color: Color.fromARGB(255, 12, 80, 239),
          ),
          hintText: hint,
          hintStyle: const TextStyle(
            color: Color.fromARGB(255, 168, 174, 180),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(
              color: Color.fromARGB(255, 243, 33, 33),
              width: 1.4,
            ),
          ),
          ),
        validator: validation,
        onSaved: onSaved,
      ),
    );
  }
}
