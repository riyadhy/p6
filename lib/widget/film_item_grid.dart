import 'package:flutter/material.dart';
import '../models/film.dart';
import '../pages/detail_film.dart';

class FilmItemGrid extends StatelessWidget {
  final Film film;

  const FilmItemGrid({super.key, required this.film});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailFilm(film: film),
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            
            Expanded(
              child: Image.network(
                film.poster,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.broken_image, size: 48),
              ),
            ),

            
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                film.judul,
                style: const TextStyle(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
