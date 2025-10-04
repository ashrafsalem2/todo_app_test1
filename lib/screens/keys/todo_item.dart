import 'package:flutter/material.dart';
import 'package:todo_app_for_keys/utils/enums/periorty.dart';

class TodoItem extends StatelessWidget {
  const TodoItem(this.text, this.periorty, {super.key});

  final String text;
  final Periorty periorty;

  @override
  Widget build(BuildContext context) {
    var icon = Icons.low_priority;
    if (periorty == Periorty.urgent) {
      icon = Icons.notifications_active;
    } else if (periorty == Periorty.normal) {
      icon = Icons.list;
    }
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(children: [Icon(icon), SizedBox(width: 16), Text(text)]),
    );
  }
}
