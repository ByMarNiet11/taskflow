import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'tasks_view_model.dart';

class TaskSearchControls extends StatefulWidget {
  const TaskSearchControls({super.key});

  @override
  State<TaskSearchControls> createState() => _TaskSearchControlsState();
}

class _TaskSearchControlsState extends State<TaskSearchControls> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: context.read<TasksViewModel>().query,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final model = context.watch<TasksViewModel>();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'Buscar por título',
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: model.setQuery,
          ),
          SwitchListTile(
            title: const Text('Solo pendientes'),
            value: model.onlyPending,
            onChanged: model.setOnlyPending,
          ),
          TextButton.icon(
            onPressed: () {
              _controller.clear();
              model.clearFilters();
            },
            icon: const Icon(Icons.filter_alt_off),
            label: const Text('Limpiar filtros'),
          ),
        ],
      ),
    );
  }
}
