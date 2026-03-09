import 'package:flutter/material.dart';
import '../models/place.dart';
import '../widgets/favorite_button.dart';

class DetailPage extends StatelessWidget {
  final Place place;

  const DetailPage({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(place.name),
        actions: const [FavoriteButton()],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: place.name,
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.landscape, size: 80),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              place.location,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(place.description, textAlign: TextAlign.justify),
          ],
        ),
      ),
    );
  }
}
