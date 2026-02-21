import 'package:flutter/material.dart';

class FormularioTexto extends StatefulWidget {
  final IconData icon;
  final String hint;
  final Color colorFondo;
  final bool isPassword;
  final Function(String) onChangeValue;

  const FormularioTexto({
    super.key,
    required this.icon,
    required this.hint,
    required this.colorFondo,
    required this.onChangeValue,
    this.isPassword = false,
  });

  @override
  State<FormularioTexto> createState() => _FormularioTextoState();
}

class _FormularioTextoState extends State<FormularioTexto> {
  bool obscureText = true;

  @override
  void initState() {
    super.initState();
    if (!widget.isPassword) {
      obscureText = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: widget.colorFondo,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Color.fromRGBO(255, 255, 255, 0.05)),
      ),
      child: TextFormField(
        onChanged: (value) => widget.onChangeValue(value),
        obscureText: widget.isPassword ? obscureText : false,
        validator: (value) {
          if (value == null || value.trim().isEmpty) return 'Campo Obligatorio';
          return null;
        },
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          prefixIcon: Icon(widget.icon, color: Colors.grey[600], size: 20),
          suffixIcon: widget.isPassword
              ? IconButton(
                  onPressed: () {
                    setState(() {
                      obscureText = !obscureText;
                    });
                  },
                  icon: Icon(
                    obscureText
                        ? Icons.visibility_off_outlined
                        : Icons.remove_red_eye_outlined,
                    color: Colors.grey[600],
                    size: 20,
                  ),
                )
              : null,
          hintText: widget.hint,
          hintStyle: TextStyle(color: Colors.grey[700]),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
          errorStyle: TextStyle(height: 0, color: Colors.transparent),
        ),
      ),
    );
  }
}
