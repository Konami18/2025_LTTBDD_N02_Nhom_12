import 'package:flutter/material.dart';

class YearDropdown extends StatelessWidget {
  final int selectedYear;
  final ValueChanged<int> onChanged;

  const YearDropdown({
    required this.selectedYear,
    required this.onChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Năm sản xuất:',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        DropdownButton<int>(
          value: selectedYear,
          dropdownColor: Colors.grey[900],
          style: const TextStyle(color: Colors.white),
          items:
              List.generate(30, (i) => DateTime.now().year - i)
                  .map(
                    (year) => DropdownMenuItem(
                      value: year,
                      child: Text('$year'),
                    ),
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
