import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:ultimate_kick_ahmedlb/model/user_card_model.dart';
import 'package:ultimate_kick_ahmedlb/provider/user_provider.dart';
import '../widgets/bottom_navigation_bar.dart';

class MarketScreen extends StatefulWidget {
  const MarketScreen({super.key});

  @override
  State<MarketScreen> createState() => _MarketScreenState();
}

class _MarketScreenState extends State<MarketScreen> {
  final Color primaryGreen = Color(0xFF33FF00);
  final Color doradoTop = Color(0xFFD4AF37);
  final Color doradoBottom = Color(0xFF5A4A11);

  bool comprando = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserProvider>().cargarPerfil();
    });
  }

  Future<void> _abrirSobre(UserProvider provider) async {
    if (provider.user!.coins < 300) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("No tienes suficientes monedas"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => comprando = true);

    List<Datum>? nuevasCartas = await provider.comprarSobre();

    setState(() => comprando = false);

    if (nuevasCartas != null && nuevasCartas.isNotEmpty) {
      _mostrarCartasObtenidas(nuevasCartas);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Hubo un error al abrir el sobre. Inténtalo de nuevo."),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _mostrarCartasObtenidas(List<Datum> cartas) {
    showDialog(
      context: context,
      barrierColor: Color(0xF2000000),
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.all(20),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "¡NUEVOS JUGADORES!",
                style: TextStyle(
                  color: Color(0xFF33FF00),
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  fontStyle: FontStyle.italic,
                  shadows: [Shadow(color: Color(0x8033FF00), blurRadius: 20)],
                ),
              ),
              SizedBox(height: 30),
              SizedBox(
                height: 450,
                child: PageView.builder(
                  controller: PageController(viewportFraction: 0.35),
                  itemCount: cartas.length,
                  itemBuilder: (context, index) => TweenAnimationBuilder(
                    tween: Tween<double>(begin: 0.8, end: 1.0),
                    duration: Duration(milliseconds: 400),
                    curve: Curves.easeOutBack,
                    builder: (context, double value, child) => Transform.scale(
                      scale: value,
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 10),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.network(
                            cartas[index].imageUrl,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 40),
              Text(
                "Desliza para ver todas",
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                ),
                child: Text(
                  "CONTINUAR",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();

    if (userProvider.isLoadingData) {
      return Scaffold(
        body: Center(child: CircularProgressIndicator(color: primaryGreen)),
      );
    }

    if (userProvider.user == null) {
      return Scaffold(
        body: Center(
          child: Text("Hubo un error", style: TextStyle(color: Colors.white)),
        ),
      );
    }

    final user = userProvider.user!;
    final cartas = userProvider.userCards;

    return Scaffold(
      bottomNavigationBar: AppBottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) context.push('/squad');
          if (index == 2) context.push('/profile');
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
                child: Row(
                  children: [
                    Text(
                      "TIENDA",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    Spacer(),
                    _pintaPastillaInfo(
                      "${user.coins}",
                      Icons.monetization_on,
                      primaryGreen,
                    ),
                    SizedBox(width: 8),
                    _pintaPastillaInfo(
                      "${cartas.length}",
                      Icons.style,
                      Colors.purpleAccent,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 50),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 30),
                height: 450,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: doradoTop, width: 1),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [doradoTop, doradoBottom],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x4DD4AF37),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 100,
                      right: -20,
                      child: Container(
                        width: 150,
                        height: 150,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0x0DFFFFFF),
                        ),
                      ),
                    ),
                    Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 40.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(height: 20),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: primaryGreen,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                "RARE PACK",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                            SizedBox(height: 15),
                            Text(
                              "ULTIMATE",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 40,
                                fontWeight: FontWeight.w900,
                                fontStyle: FontStyle.italic,
                                height: 0.9,
                              ),
                            ),
                            Text(
                              "PACK",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 40,
                                fontWeight: FontWeight.w900,
                                fontStyle: FontStyle.italic,
                                height: 0.9,
                                shadows: [
                                  Shadow(
                                    color: Color(0x80FFFFFF),
                                    blurRadius: 10,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  "Un sobre con 5 cartas que te ayudarán a crear tu equipo",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ),
              SizedBox(height: 30),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: SizedBox(
                  width: 700,
                  child: ElevatedButton(
                    onPressed: comprando
                        ? null
                        : () => _abrirSobre(userProvider),
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 60),
                      backgroundColor: primaryGreen,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 10,
                      shadowColor: Color(0x8033FF00),
                    ),
                    child: comprando
                        ? CircularProgressIndicator(color: Colors.black)
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.shopping_cart, size: 20),
                              SizedBox(width: 10),
                              Text(
                                "COMPRAR SOBRE — 300",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              SizedBox(width: 5),
                              Icon(Icons.monetization_on, size: 16),
                            ],
                          ),
                  ),
                ),
              ),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pintaPastillaInfo(String amount, IconData icon, Color iconColor) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Color(0x80000000),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Color(0x1AFFFFFF)),
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 15),
          SizedBox(width: 10),
          Text(
            amount,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
