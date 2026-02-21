import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:ultimate_kick_ahmedlb/model/user_model.dart';
import 'package:ultimate_kick_ahmedlb/provider/user_provider.dart';
import 'package:ultimate_kick_ahmedlb/search/card_search_delegate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/bottom_navigation_bar.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final Color primaryGreen = Color(0xFF33FF00);
  final Color colorCard = Color(0xFF1E222D);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserProvider>().cargarPerfil();
    });
  }

  void _venderCarta(BuildContext context, String cardId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: colorCard,
        title: Text("¿Vender carta?", style: TextStyle(color: Colors.white)),
        content: Text(
          "Recibirás monedas a cambio. Esta acción no se puede deshacer.",
          style: TextStyle(color: Colors.grey),
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text("Cancelar", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              context.pop();
              bool exito = await context.read<UserProvider>().venderCarta(
                cardId,
              );
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    exito
                        ? "Carta vendida exitosamente"
                        : "Error al vender la carta",
                  ),
                  backgroundColor: exito ? Colors.green : Colors.red,
                ),
              );
            },
            child: Text("Vender", style: TextStyle(color: Colors.white)),
          ),
        ],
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
          child: Text(
            "Hubo un error al cargar tu perfil",
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
    }

    final user = userProvider.user!;
    final cartas = userProvider.userCards;

    return Scaffold(
      bottomNavigationBar: AppBottomNavigationBar(
        currentIndex: 2,
        onTap: (index) {
          if (index == 0) context.push('/squad');
          if (index == 1) context.push('/market');
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "MI PLANTILLA",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        fontStyle: FontStyle.italic,
                        letterSpacing: 1,
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => showSearch(
                            context: context,
                            delegate: CardSearchDelegate(cartas),
                          ),
                          icon: Icon(Icons.search, color: primaryGreen),
                          style: IconButton.styleFrom(
                            backgroundColor: Color(0x1A33FF00),
                            side: BorderSide(color: Color(0x8033FF00)),
                          ),
                        ),
                        SizedBox(width: 10),
                        IconButton(
                          onPressed: () {
                            context.read<UserProvider>().clearData();
                            context.go('/');
                          },
                          icon: Icon(Icons.logout, color: Colors.red),
                          style: IconButton.styleFrom(
                            backgroundColor: Color(0x1AFF0000),
                            side: BorderSide(color: Color(0x80FF0000)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20),
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: colorCard,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: Color(0x0DFFFFFF)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: primaryGreen, width: 3),
                        color: Colors.grey[900],
                      ),
                      child: Icon(Icons.person, size: 40, color: Colors.white),
                    ),
                    SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                user.username,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: 10),
                              GestureDetector(
                                onTap: () => _editaNombre(context, user),
                                child: Icon(
                                  Icons.edit,
                                  color: primaryGreen,
                                  size: 18,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Text(
                            "ENTRENADOR",
                            style: TextStyle(color: Colors.grey, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 25),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    _infoCard("COINS", "${user.coins}", Icons.monetization_on),
                    SizedBox(width: 15),
                    _infoCard("CARDS", "${cartas.length}", Icons.style),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "MIS CARTAS",
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 15),
              cartas.isEmpty
                  ? Padding(
                      padding: EdgeInsets.all(20.0),
                      child: Text(
                        "No tienes cartas",
                        style: TextStyle(color: Colors.white),
                      ),
                    )
                  : Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 250,
                          childAspectRatio: 0.65,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                        ),
                        itemCount: cartas.length,
                        itemBuilder: (context, index) {
                          final card = cartas[index];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () =>
                                      _muestraImagen(context, card.imageUrl),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.network(
                                      card.imageUrl,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 8),
                              Row(
                                children: [
                                  Expanded(
                                    child: SizedBox(
                                      height: 30,
                                      child: ElevatedButton(
                                        onPressed: () => _compartirPorWhatsapp(
                                          card.imageUrl,
                                        ),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.green,
                                          foregroundColor: Colors.white,
                                          padding: EdgeInsets.zero,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                        ),
                                        child: Icon(Icons.share, size: 20),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Expanded(
                                    child: SizedBox(
                                      height: 30,
                                      child: ElevatedButton(
                                        onPressed: () =>
                                            _venderCarta(context, card.cardId),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.red[700],
                                          foregroundColor: Colors.black,
                                          padding: EdgeInsets.zero,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                        ),
                                        child: Icon(
                                          Icons.monetization_on,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          );
                        },
                      ),
                    ),
              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoCard(String label, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: colorCard,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Color(0x0DFFFFFF)),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.grey[500], size: 16),
            SizedBox(height: 10),
            Text(
              value,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 5),
            Text(
              label,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _editaNombre(BuildContext context, UserClass currentUser) {
    TextEditingController controller = TextEditingController(
      text: currentUser.username,
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: colorCard,
        title: Text(
          "Editar nombre de usuario",
          style: TextStyle(color: Colors.white),
        ),
        content: TextField(
          controller: controller,
          style: TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintStyle: TextStyle(color: Colors.grey),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: primaryGreen),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text("Cancelar", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryGreen,
              foregroundColor: Colors.black,
            ),
            onPressed: () async {
              final nuevoNombre = controller.text.trim();
              if (nuevoNombre.isEmpty || nuevoNombre == currentUser.username) {
                context.pop();
                return;
              }
              final messenger = ScaffoldMessenger.of(context);
              context.pop();
              bool exito = await context.read<UserProvider>().updateUsername(
                nuevoNombre,
              );
              messenger.showSnackBar(
                SnackBar(
                  content: Text(
                    exito
                        ? "Nombre actualizado correctamente"
                        : "Error al actualizar nombre",
                  ),
                  backgroundColor: exito ? Colors.green : Colors.red,
                  behavior: SnackBarBehavior.floating,
                  margin: EdgeInsets.only(bottom: 20, left: 20, right: 20),
                ),
              );
            },
            child: Text("Guardar"),
          ),
        ],
      ),
    );
  }

  Future<void> _compartirPorWhatsapp(String imageUrl) async {
    final Uri whatsappUrl = Uri.parse(
      "https://wa.me/?text=${Uri.encodeComponent("¡Mira la carta de mi plantilla!\n$imageUrl")}",
    );
    await launchUrl(whatsappUrl, mode: LaunchMode.externalApplication);
  }

  void _muestraImagen(BuildContext context, String imageUrl) {
    showDialog(
      context: context,
      barrierColor: Color(0xE6000000),
      builder: (_) => GestureDetector(
        onTap: () => context.pop(),
        child: Padding(
          padding: EdgeInsets.all(40.0),
          child: InteractiveViewer(
            child: Image.network(imageUrl, fit: BoxFit.contain),
          ),
        ),
      ),
    );
  }
}
