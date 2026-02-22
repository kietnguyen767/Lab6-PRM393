// lib/widgets/genre_chips.dart
import 'package:flutter/material.dart';

class GenreChips extends StatelessWidget {
  final List<String> allGenres;
  final Set<String> selectedGenres;
  final Function(String, bool) onSelected;

  const GenreChips({
    Key? key,
    required this.allGenres,
    required this.selectedGenres,
    required this.onSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8.0,
      runSpacing: 4.0,
      children: allGenres.map((genre) {
        final isSelected = selectedGenres.contains(genre);
        return FilterChip(
          label: Text(genre),
          selected: isSelected,
          onSelected: (bool selected) {
            onSelected(genre, selected);
          },
        );
      }).toList(),
    );
  }
}