import 'package:flutter/material.dart';

class ContinentChipBar extends StatelessWidget {
  final List<String> continents;
  final String selected;
  final ValueChanged<String> onSelected;
  const ContinentChipBar({super.key, required this.continents, required this.selected, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(children: [
        for (final c in continents)
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(c),
              selected: selected == c,
              onSelected: (_) => onSelected(c),
            ),
          ),
      ]),
    );
  }
}
