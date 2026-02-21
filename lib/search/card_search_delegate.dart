import 'package:flutter/material.dart';
import 'package:ultimate_kick_ahmedlb/model/user_card_model.dart';

class CardSearchDelegate extends SearchDelegate {
  final List<Datum> userCards;

  CardSearchDelegate(this.userCards);

  @override
  String? get searchFieldLabel => 'Buscar carta por nombre...';

  @override
  ThemeData appBarTheme(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return theme.copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: Color(0xFF1E222D),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: TextStyle(color: Colors.grey),
        border: InputBorder.none,
      ),
      scaffoldBackgroundColor: Color(0xFF121212),
      textTheme: theme.textTheme.copyWith(
        titleLarge: TextStyle(color: Colors.white, fontSize: 18),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: Color(0xFF33FF00),
      ),
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: Icon(Icons.clear, color: Colors.grey),
          onPressed: () => query = '',
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return buildSuggestions(context);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.isEmpty) {
      return Center(
        child: Icon(Icons.style, color: Color(0x33808080), size: 150),
      );
    }

    final sugerencias = userCards.where((card) {
      return card.name.toLowerCase().contains(query.toLowerCase());
    }).toList();

    if (sugerencias.isEmpty) {
      return Center(
        child: Text(
          "No tienes ninguna carta con ese nombre",
          style: TextStyle(color: Colors.grey, fontSize: 16),
        ),
      );
    }

    return GridView.builder(
      padding: EdgeInsets.all(20),
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 180,
        childAspectRatio: 0.72,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
      ),
      itemCount: sugerencias.length,
      itemBuilder: (context, index) {
        final card = sugerencias[index];
        return GestureDetector(
          onTap: () {
            showDialog(
              context: context,
              barrierColor: Color(0xE6000000),
              builder: (_) => GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Padding(
                  padding: EdgeInsets.all(40.0),
                  child: InteractiveViewer(
                    child: Image.network(card.imageUrl, fit: BoxFit.contain),
                  ),
                ),
              ),
            );
          },
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(card.imageUrl, fit: BoxFit.cover),
          ),
        );
      },
    );
  }
}
