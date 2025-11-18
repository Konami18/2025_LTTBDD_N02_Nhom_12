import 'dart:typed_data';
import 'package:flutter/material.dart';

class PosterPicker extends StatelessWidget {
  final Uint8List? imageBytes;
  final VoidCallback onTap;

  const PosterPicker({this.imageBytes, required this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: 180,
        height: 260,
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white12),
          boxShadow: [
            if (imageBytes != null)
              BoxShadow(
                // ignore: deprecated_member_use
                color: Colors.redAccent.withOpacity(0.3),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
          ],
        ),
        child: imageBytes == null
            ? const Center(
                child: Text('Chọn ảnh', style: TextStyle(color: Colors.white54, fontSize: 16)),
              )
            : ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.memory(imageBytes!, fit: BoxFit.cover),
              ),
      ),
    );
  }
}
