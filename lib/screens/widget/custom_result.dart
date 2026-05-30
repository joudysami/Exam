import 'package:flutter/material.dart';
class FilterChipBar extends StatelessWidget {
  final List<String> chips;
  final String selected;
  final ValueChanged<String> onSelected;

  const FilterChipBar({
    super.key,
    required this.chips,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      children: chips.map((label) {
        final bool active = label == selected;
        return ChoiceChip(
          label: Text(label),
          selected: active,
          onSelected: (_) => onSelected(label),
          selectedColor: const Color(0xFF1C74E9),
          backgroundColor: const Color(0xFFF8FAFC),
          labelStyle: TextStyle(
            color: active ? Colors.white : const Color(0xFF334155),
            fontWeight: FontWeight.w700,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        );
      }).toList(),
    );
  }
}

