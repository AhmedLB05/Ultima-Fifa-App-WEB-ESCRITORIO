import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:ultimate_kick_ahmedlb/model/user_card_model.dart';
import 'package:ultimate_kick_ahmedlb/preferences/user_preferences.dart';
import 'package:ultimate_kick_ahmedlb/provider/user_provider.dart';
import '../widgets/bottom_navigation_bar.dart';

class SquadScreen extends StatefulWidget {
  const SquadScreen({super.key});

  @override
  State<SquadScreen> createState() => _SquadScreenState();
}

class _SquadScreenState extends State<SquadScreen> {
  final Color primaryGreen = Color(0xFF33FF00);
  final Color colorCard = Color(0xFF1E222D);

  String? _posicionSeleccionada;

  @override
  void initState() {
    super.initState();
    _cargarAlineacionGuardada();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<UserProvider>();
      if (provider.user == null) {
        provider.cargarPerfil();
      }
    });
  }

  final Map<String, Datum?> _alineacion = {
    "LW": null,
    "ST": null,
    "RW": null,
    "CM1": null,
    "CAM": null,
    "CM2": null,
    "LB": null,
    "CB1": null,
    "CB2": null,
    "RB": null,
    "GK": null,
  };

  int _calculaRating() {
    final cartasOcupadas = _alineacion.values.whereType<Datum>();
    if (cartasOcupadas.isEmpty) return 0;
    int ratingTotal = 0;
    for (var carta in cartasOcupadas) {
      ratingTotal = ratingTotal + carta.rating;
    }
    double media = ratingTotal / 11;
    return media.round();
  }

  void _guardarAlineacionLocal() {
    Map<String, dynamic> mapaParaGuardar = {};
    _alineacion.forEach((posicion, carta) {
      mapaParaGuardar[posicion] = carta?.toJson();
    });
    String jsonString = jsonEncode(mapaParaGuardar);
    UserPreferences().setAlineacion(jsonString);
  }

  void _cargarAlineacionGuardada() {
    String jsonString = UserPreferences().alineacionGuardada;
    if (jsonString.isNotEmpty) {
      Map<String, dynamic> mapaCargado = jsonDecode(jsonString);
      setState(() {
        mapaCargado.forEach((posicion, datosCarta) {
          if (datosCarta != null) {
            _alineacion[posicion] = Datum.fromJson(datosCarta);
          } else {
            _alineacion[posicion] = null;
          }
        });
      });
    }
  }

  void _seleccionarJugador(String posicion) {
    setState(() {
      _posicionSeleccionada = posicion;
    });
  }

  void _vaciarEquipo() {
    setState(() {
      _alineacion.updateAll((key, value) => null);
      _posicionSeleccionada = null;
    });
    _guardarAlineacionLocal();
  }

  Widget _buildPanelDerecho() {
    if (_posicionSeleccionada == null) {
      return Container(
        color: colorCard,
        child: Center(
          child: Text(
            "Selecciona una posición\nen el campo",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey, fontSize: 18),
          ),
        ),
      );
    }

    final todasLasCartas = context.read<UserProvider>().userCards;
    final cartasDisponibles = todasLasCartas
        .where((c) => !_alineacion.values.any((a) => a?.cardId == c.cardId))
        .toList();

    return Container(
      color: colorCard,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(15.0),
            child: Text(
              "Jugadores disponibles:",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: cartasDisponibles.isEmpty
                ? Center(
                    child: Text(
                      "No tienes jugadores disponibles",
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    itemCount: cartasDisponibles.length,
                    itemBuilder: (context, index) {
                      final carta = cartasDisponibles[index];
                      return ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            carta.imageUrl,
                            width: 40,
                            fit: BoxFit.cover,
                          ),
                        ),
                        title: Text(
                          carta.name,
                          style: TextStyle(color: Colors.white),
                        ),
                        subtitle: Text(
                          "Rating: ${carta.rating} - ${carta.position}",
                          style: TextStyle(color: Colors.grey),
                        ),
                        trailing: Icon(Icons.add_circle, color: primaryGreen),
                        onTap: () {
                          setState(() {
                            _alineacion[_posicionSeleccionada!] = carta;
                            _posicionSeleccionada = null;
                          });
                          _guardarAlineacionLocal();
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int ratingActual = _calculaRating();
    final userProvider = context.watch<UserProvider>();

    if (userProvider.isLoadingData || userProvider.user == null) {
      return Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: Color(0xFF33FF00)),
        ),
      );
    }
    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.0,
                      vertical: 10,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "CREA TU EQUIPO",
                              style: TextStyle(
                                color: primaryGreen,
                                fontSize: 12,
                                letterSpacing: 1,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Row(
                              children: [
                                Text(
                                  "MIS TITULARES",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Icon(
                                  Icons.verified,
                                  color: primaryGreen,
                                  size: 18,
                                ),
                              ],
                            ),
                          ],
                        ),
                        TweenAnimationBuilder<double>(
                          key: ValueKey(ratingActual),
                          tween: Tween<double>(begin: 0.8, end: 1.0),
                          duration: Duration(milliseconds: 300),
                          curve: Curves.elasticOut,
                          builder: (context, scale, child) => Transform.scale(
                            scale: scale,
                            child: Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: primaryGreen,
                                  width: 3,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0x4D33FF00),
                                    blurRadius: 10,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                "$ratingActual",
                                style: TextStyle(
                                  color: primaryGreen,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  height: 1,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.0,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            alignment: Alignment.center,
                            padding: EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: Color(0x0DFFFFFF),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Color(0x4D33FF00)),
                            ),
                            child: Text(
                              "FORMACION  4-3-3 (ATAQUE)",
                              style: TextStyle(
                                color: primaryGreen,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: _vaciarEquipo,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red[900],
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 10,
                            ),
                            minimumSize: Size.zero,
                          ),
                          child: Text(
                            "Vaciar",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: Colors.white24, width: 2),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0xFF2E7D32),
                            Color(0xFF1B5E20),
                            Color(0xFF2E7D32),
                            Color(0xFF1B5E20),
                          ],
                          stops: [0.25, 0.25, 0.5, 0.5],
                          tileMode: TileMode.repeated,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(28),
                        child: Stack(
                          children: [
                            Positioned.fill(
                              child: CustomPaint(painter: PintaCampo()),
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                SizedBox(height: 10),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    _pintaPosJugadores("LW", "LW"),
                                    _pintaPosJugadores("ST", "ST"),
                                    _pintaPosJugadores("RW", "RW"),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    _pintaPosJugadores("CM1", "CM"),
                                    _pintaPosJugadores("CAM", "CAM"),
                                    _pintaPosJugadores("CM2", "CM"),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    _pintaPosJugadores("LB", "LB"),
                                    _pintaPosJugadores("CB1", "CB"),
                                    _pintaPosJugadores("CB2", "CB"),
                                    _pintaPosJugadores("RB", "RB"),
                                  ],
                                ),
                                _pintaPosJugadores("GK", "GK"),
                                SizedBox(height: 40),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(width: 2, color: Colors.white24),
            Expanded(flex: 1, child: _buildPanelDerecho()),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) context.push('/market');
          if (index == 2) context.push('/profile');
        },
      ),
    );
  }

  Widget _pintaPosJugadores(String posKey, String posLabel) {
    final cartaAsignada = _alineacion[posKey];
    final isSeleccionada = _posicionSeleccionada == posKey;

    return GestureDetector(
      onTap: () => _seleccionarJugador(posKey),
      child: Column(
        children: [
          Container(
            width: 95,
            height: 110,
            decoration: BoxDecoration(
              color: cartaAsignada == null ? Colors.black54 : Color(0xFF1E1E1E),
              border: Border.all(
                color: isSeleccionada
                    ? Colors.white
                    : (cartaAsignada == null ? Colors.white30 : primaryGreen),
                width: isSeleccionada ? 3.0 : 2.0,
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: cartaAsignada != null || isSeleccionada
                  ? [
                      BoxShadow(
                        color: Color(0x66000000),
                        blurRadius: 10,
                        spreadRadius: 1,
                      ),
                    ]
                  : null,
            ),
            child: cartaAsignada == null
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        posLabel,
                        style: TextStyle(
                          color: Colors.white70,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      Icon(
                        Icons.add_circle_outline,
                        color: Colors.white54,
                        size: 25,
                      ),
                    ],
                  )
                : Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            cartaAsignada.imageUrl,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
          SizedBox(height: 4),
          if (cartaAsignada != null)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Color(0xCC000000),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                cartaAsignada.name,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
      ),
    );
  }
}

class PintaCampo extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Color(0x4DFFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    canvas.drawLine(
      Offset(0, size.height / 2),
      Offset(size.width, size.height / 2),
      paint,
    );
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), 40, paint);
    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      3,
      paint..style = PaintingStyle.fill,
    );
    paint.style = PaintingStyle.stroke;

    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(size.width / 2, 0),
        width: 140,
        height: 100,
      ),
      paint,
    );
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(size.width / 2, size.height),
        width: 140,
        height: 100,
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
