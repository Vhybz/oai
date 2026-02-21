
import 'package:flutter/material.dart';

class GlowingAvatar extends StatelessWidget {
  final String imageUrl;

  const GlowingAvatar({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.7),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: CircleAvatar(
        radius: 80,
        backgroundImage: NetworkImage(imageUrl),
      ),
    );
  }
}
