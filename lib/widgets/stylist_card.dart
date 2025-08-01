import 'package:flutter/material.dart';

class StylistCard extends StatelessWidget {
  final String name;
  final int experience;
  final int rating;
  final String imageUrl;

  StylistCard({
    required this.name,
    required this.experience,
    required this.rating,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: NetworkImage(imageUrl),
          radius: 24,
        ),
        title: Text(name),
        subtitle: Text('$experience years experience'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(5, (index) => Icon(
            Icons.star,
            color: index < rating ? Colors.amber : Colors.grey,
            size: 16,
          )),
        ),
      ),
    );
  }
}
