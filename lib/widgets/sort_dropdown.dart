// lib/widgets/sort_dropdown.dart
import 'package:flutter/material.dart';

class SortDropdown extends StatelessWidget {
  final String selectedSort;
  final List<String> sortOptions;
  final ValueChanged<String?> onChanged;

  const SortDropdown({
    Key? key,
    required this.selectedSort,
    required this.sortOptions,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text("Sort by:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        DropdownButton<String>(
          value: selectedSort,
          items: sortOptions.map((String option) {
            return DropdownMenuItem<String>(
              value: option,
              child: Text(option),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }
}