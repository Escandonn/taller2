import 'package:flutter/material.dart';


class BodegaCard extends StatelessWidget {
  final String id;
  final String name;
  final VoidCallback onTap;


  const BodegaCard({super.key, required this.id, required this.name, required this.onTap});


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('ID: $id'),
            ],
          ),
        ),
      ),
    );
  }
}