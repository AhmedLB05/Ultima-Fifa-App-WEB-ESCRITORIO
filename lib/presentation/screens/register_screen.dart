import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:ultimate_kick_ahmedlb/provider/user_provider.dart';
import 'package:ultimate_kick_ahmedlb/presentation/widgets/formulario_texto.dart';
import 'package:ultimate_kick_ahmedlb/presentation/widgets/titulo_formulario.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  String username = '';
  String email = '';
  String pass = '';
  bool isLoading = false;
  String errorText = '';

  final Color primaryGreen = Color(0xFF33FF00);
  final Color tarjetaOscura = Color(0xFF1E222D);
  final Color inputOscuro = Color(0xFF151922);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<UserProvider>(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 10.0),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon: Icon(Icons.arrow_back_ios_new, color: Colors.white),
                  onPressed: () => context.pop(),
                  style: IconButton.styleFrom(backgroundColor: Colors.white10),
                ),
              ),
              SizedBox(height: 10),
              Icon(Icons.sports_soccer, size: 80, color: primaryGreen),
              SizedBox(height: 15),
              Text(
                "REGÍSTRATE",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Forma parte de nuestra gran plantilla",
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              SizedBox(height: 30),
              Container(
                padding: EdgeInsets.all(25),
                width: 700,
                decoration: BoxDecoration(
                  color: tarjetaOscura,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TituloFormulario("NOMBRE DE USUARIO"),
                    SizedBox(height: 10),
                    FormularioTexto(
                      icon: Icons.person_outline,
                      hint: "FifaUser",
                      colorFondo: inputOscuro,
                      onChangeValue: (val) => username = val,
                    ),
                    SizedBox(height: 20),
                    TituloFormulario("CORREO ELECTRÓNICO"),
                    SizedBox(height: 10),
                    FormularioTexto(
                      icon: Icons.alternate_email,
                      hint: "fifa@gmail.com",
                      colorFondo: inputOscuro,
                      onChangeValue: (val) => email = val,
                    ),
                    SizedBox(height: 20),
                    TituloFormulario("CONTRASEÑA"),
                    SizedBox(height: 10),
                    FormularioTexto(
                      icon: Icons.lock_outline,
                      hint: "contraseña",
                      colorFondo: inputOscuro,
                      isPassword: true,
                      onChangeValue: (val) => pass = val,
                    ),
                    SizedBox(height: 25),
                    ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : () async {
                              setState(() {
                                isLoading = true;
                                errorText = '';
                              });
                              bool registroExitoso = await provider.register(
                                email,
                                pass,
                                username,
                              );
                              if (registroExitoso) {
                                bool loginExitoso = await provider.login(
                                  email,
                                  pass,
                                );
                                if (loginExitoso) {
                                  context.go('/squad');
                                } else {
                                  context.go('/login');
                                }
                              } else {
                                setState(() {
                                  isLoading = false;
                                  errorText = 'Error al registrar';
                                });
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(double.infinity, 55),
                        backgroundColor: primaryGreen,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: isLoading
                          ? CircularProgressIndicator(color: Colors.black)
                          : Text(
                              "REGISTRARSE",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                    if (errorText.isNotEmpty)
                      Padding(
                        padding: EdgeInsets.only(top: 10),
                        child: Text(
                          errorText,
                          style: TextStyle(color: Colors.red, fontSize: 13),
                          textAlign: TextAlign.center,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
