import 'package:flutter/material.dart';

class StatusBadge extends StatelessWidget {

  final String status;

  const StatusBadge({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {

    Color color;

    switch (status) {

      case 'Pending':
        color = Colors.orange;
        break;

      case 'In Progress':
        color = Colors.blue;
        break;

      case 'Resolved':
        color = Colors.green;
        break;

      default:
        color = Colors.grey;
    }

    return Container(

      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),

      decoration: BoxDecoration(
        color: color,

        borderRadius:
            BorderRadius.circular(20),
      ),

      child: Text(
        status,

        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}