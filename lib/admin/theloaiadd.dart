import 'package:flutter/material.dart';

class GenreDropdown extends StatelessWidget {
  final String selectedGenre;
  final ValueChanged<String> onChanged;

  const GenreDropdown({
    required this.selectedGenre,
    required this.onChanged,
    super.key,
  });

  static const genres = [
    'Hành động',
    'Tình cảm',
    'Kinh dị',
    'Hài hước',
    'Viễn tưởng',
    'Hoạt hình',
    'Tài liệu',
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Thể loại:',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        DropdownButton<String>(
          value: selectedGenre,
          dropdownColor: Colors.grey[900],
          style: const TextStyle(color: Colors.white),
          items: genres
              .map(
                (g) =>
                    DropdownMenuItem(value: g, child: Text(g)),
              )
              .toList(),
          onChanged: (value) {
            if (value != null) onChanged(value);
          },
        ),
      ],
    );
  }
}
