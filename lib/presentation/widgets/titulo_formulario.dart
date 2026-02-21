import 'package:flutter/material.dart';

class TituloFormulario extends StatelessWidget {
  final String text;
  const TituloFormulario(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: Colors.grey[500],
        fontSize: 10,
        fontWeight: FontWeight.bold,
        letterSpacing: 1,
      ),
    );
  }
}
