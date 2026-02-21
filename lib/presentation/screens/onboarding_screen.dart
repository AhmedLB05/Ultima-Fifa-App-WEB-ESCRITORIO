import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ultimate_kick_ahmedlb/preferences/user_preferences.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  bool esUltimaPagina = false;

  final Color primaryGreen = Color(0xFF33FF00);

  final List<Map<String, dynamic>> _paginas = [
    {
      "titulo": "ABRE SOBRES",
      "texto": "Consigue jugadores únicos para mejorar tu plantilla",
      "icon": Icons.unarchive_outlined,
    },
    {
      "titulo": "CREA TU EQUIPO",
      "texto":
          "Coloca a tus jugadores en su posición y sube la media de tu equipo",
      "icon": Icons.shield_outlined,
    },
    {
      "titulo": "GESTIONA TU CLUB",
      "texto":
          "Vende las cartas que no necesites para conseguir monedas y seguir comprando",
      "icon": Icons.monetization_on_outlined,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                onPageChanged: (index) {
                  setState(
                    () => esUltimaPagina = (index == _paginas.length - 1),
                  );
                },
                itemCount: _paginas.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.all(40.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _paginas[index]["icon"],
                          size: 120,
                          color: primaryGreen,
                        ),
                        SizedBox(height: 40),
                        Text(
                          _paginas[index]["titulo"],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            fontStyle: FontStyle.italic,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          _paginas[index]["texto"],
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: esUltimaPagina
                  ? ElevatedButton(
                      onPressed: () {
                        UserPreferences().setOnboardingVisto(true);
                        if (UserPreferences().token.isNotEmpty) {
                          context.go('/squad');
                        } else {
                          context.go('/');
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryGreen,
                        foregroundColor: Colors.black,
                        minimumSize: Size(double.infinity, 55),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(
                        "EMPEZAR",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          letterSpacing: 1,
                        ),
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: () =>
                              _controller.jumpToPage(_paginas.length - 1),
                          child: Text(
                            "Saltar",
                            style: TextStyle(color: Colors.grey, fontSize: 16),
                          ),
                        ),
                        TextButton(
                          onPressed: () => _controller.nextPage(
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeIn,
                          ),
                          child: Text(
                            "Siguiente",
                            style: TextStyle(
                              color: primaryGreen,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
