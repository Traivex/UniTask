import 'package:flutter/material.dart';
import '../models/tarea.dart';
import '../services/firestore_service.dart';
import '../screens/task_form_screen.dart';
import 'progress_screen.dart';
import '../services/notification_service.dart';


class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final FirestoreService _service = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('UniTask'),
      actions:[
        IconButton(
            icon: const Icon(Icons.bar_chart),
            onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ProgressScreen()),
            ),
        ),
      ],
      ),
      body: StreamBuilder<List<Tarea>>(
        stream: _service.obtenerTareas(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final tareas = snapshot.data ?? [];
          if (tareas.isEmpty) {
            return const Center(child: Text('No tienes tareas pendientes'));
          }
          return ListView.builder(
            itemCount: tareas.length,
            itemBuilder: (context, index) {
              final tarea = tareas[index];
              return ListTile(
  leading: Checkbox(
    value: tarea.completada,
    onChanged: (val) {
      final completada = val ?? false;
      _service.actualizarEstado(tarea.id, completada);
      if (completada) {
        NotificationService.cancelar(tarea.id.hashCode);
      }
    },
  ),
  title: Text(tarea.titulo),
  subtitle: Text(tarea.materia),
  trailing: IconButton(
    icon: const Icon(Icons.delete, color: Colors.red),
    onPressed: () {
      _service.eliminarTarea(tarea.id);
      NotificationService.cancelar(tarea.id.hashCode);
    },
  ),
);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const TaskFormScreen()),
        ),
      ),
    );
  }
}