import 'package:flutter/material.dart';
import '../models/place.dart';
import '../widgets/place_card.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<Place> places = [
    Place(
      name: 'Pantai Kuta',
      location: 'Bali',
      description: 'Pantai terkenal dengan pasir putih.',
    ),
    Place(
      name: 'Gunung Bromo',
      location: 'Jawa Timur',
      description: 'Gunung berapi dengan pemandangan indah.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Wisata')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 600) {
            // Mode tablet / web
            return GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 3,
              ),
              itemCount: places.length,
              itemBuilder: (context, index) {
                return PlaceCard(
                  place: places[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailPage(place: places[index]),
                      ),
                    );
                  },
                );
              },
            );
          } else {
            // Mode mobile
            return ListView.builder(
              itemCount: places.length,
              itemBuilder: (context, index) {
                return PlaceCard(
                  place: places[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailPage(place: places[index]),
                      ),
                    );
                  },
                );
              },
            );
          }
        },
      ),
    );
  }
}
