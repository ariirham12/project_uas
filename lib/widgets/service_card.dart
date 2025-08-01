import 'package:flutter/material.dart';

class ServiceCard extends StatelessWidget {
  final String title, duration;
  final double price;
  final int rating;

  ServiceCard({
    required this.title,
    required this.duration,
    required this.price,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: CircleAvatar(child: Icon(Icons.cut)),
        title: Text(title),
        subtitle: Text('$duration | \$${price.toStringAsFixed(0)}'),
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
