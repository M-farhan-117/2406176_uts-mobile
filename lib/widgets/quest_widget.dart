import 'package:flutter/material.dart';

class QuestWidget extends StatelessWidget {
  final bool complete;
  final String title;
  final String rank;
  final String reward;
  final String image;
  final String desc;
  final VoidCallback onTap;

  const QuestWidget({
    super.key,
    required this.complete, required this.rank, required this.title,
    required this.reward, required this.image, required this.desc, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: Icon(
          complete ? Icons.check_circle : Icons.radio_button_unchecked,
          color: complete ? Colors.green : Colors.grey,
        ),
        title: Text(title),
        subtitle: Text("Rank: $rank"),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}