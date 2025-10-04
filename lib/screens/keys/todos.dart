import 'package:flutter/material.dart';
import 'package:todo_app_for_keys/models/todo.dart';
import 'package:todo_app_for_keys/screens/keys/checkable_todo_item.dart';
import 'package:todo_app_for_keys/screens/keys/todo_item.dart';
import 'package:todo_app_for_keys/utils/enums/periorty.dart';

class Todos extends StatefulWidget {
  const Todos({super.key});

  @override
  State<Todos> createState() => _KeysState();
}

class _KeysState extends State<Todos> {
  var _order = 'asc';
  final List<Todo> _todos = [
    Todo('Learn Flutter', Periorty.urgent),
    Todo('Mcsa', Periorty.normal),
    Todo('Play', Periorty.low),
  ];

  List<Todo> get _orderedTodoList {
    final _unOrdered = List.of(_todos);
    _unOrdered.sort((a, b) {
      final aThenB = a.text.compareTo(b.text);
      return _order == 'asc' ? aThenB : -aThenB;
    });
    return _unOrdered;
  }

  void _changeOrder() {
    setState(() {
      _order = _order == 'asc' ? 'desc' : 'asc';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: AlignmentGeometry.centerRight,
          child: TextButton.icon(
            onPressed: _changeOrder,
            label: Text('Sorted ${_order == 'asc' ? 'asc' : 'desc'}'),
            icon: _order == 'asc'
                ? Icon(Icons.arrow_upward)
                : Icon(Icons.arrow_downward),
          ),
        ),
        Expanded(
          child: Column(
            children: [
              for (final todo in _orderedTodoList)
                CheckableTodoItem(
                  key: ObjectKey(todo),
                  todo.text,
                  todo.periorty,
                ),
            ],
          ),
        ),
      ],
    );
  }
}
