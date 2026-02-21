import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class InitialScreen extends StatelessWidget {
  const InitialScreen({super.key});

  static Color primaryGreen = Color(0xFF33FF00);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 10.0),
            child: Column(
              children: [
                Spacer(flex: 2),
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    border: Border.all(color: primaryGreen, width: 2),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x4C39FF07),
                        blurRadius: 20,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Icon(Icons.sports_soccer, size: 50, color: primaryGreen),
                ),
                SizedBox(height: 40),
                Text(
                  "FUT",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 42,
                    fontWeight: FontWeight.w900,
                    fontStyle: FontStyle.italic,
                    height: 0.9,
                  ),
                ),
                Text(
                  "CHAMPIONS",
                  style: TextStyle(
                    color: primaryGreen,
                    fontSize: 42,
                    fontWeight: FontWeight.w900,
                    fontStyle: FontStyle.italic,
                    height: 0.9,
                    shadows: [Shadow(color: Color(0x7F24FF07), blurRadius: 15)],
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  "COLECCIONA - COMPITE - CREA TU EQUIPO",
                  style: TextStyle(
                    color: Colors.grey[300],
                    fontSize: 12,
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Spacer(flex: 3),
                SizedBox(
                  width: 600,
                  child: Column(
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => context.push('/login'),
                        style: OutlinedButton.styleFrom(
                          minimumSize: Size(double.infinity, 55),
                          side: BorderSide(color: primaryGreen, width: 1.5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          backgroundColor: Colors.transparent,
                        ),
                        icon: Icon(Icons.login, color: Colors.white),
                        label: Text(
                          "LOGIN",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15),
                SizedBox(
                  width: 600,
                  child: Column(
                    children: [
                      ElevatedButton.icon(
                        onPressed: () => context.push('/register'),
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(double.infinity, 55),
                          backgroundColor: Color(0x7F24FF07),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 0,
                          side: BorderSide(color: Color(0x33FFFFFF)),
                        ),
                        icon: Icon(Icons.person_add_alt_1, color: Colors.white),
                        label: Text(
                          "REGISTER",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
