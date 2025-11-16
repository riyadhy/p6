import 'package:flutter/material.dart';
import '../models/film.dart';

class DetailFilm extends StatelessWidget {
  final Film film;

  const DetailFilm({super.key, required this.film});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(film.judul)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center, 
          children: [
            Image.network(
              film.poster,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.broken_image, size: 80),
            ),
            const SizedBox(height: 16),

            Text(
              film.judul,
              textAlign: TextAlign.center, 
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "Sutradara: ${film.sutradara}",
              textAlign: TextAlign.center, 
            ),

            const SizedBox(height: 16),

            Text(
              film.deskripsi,
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }
}
