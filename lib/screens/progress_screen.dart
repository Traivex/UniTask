import 'package:flutter/material.dart';
import '../models/tarea.dart';
import '../services/firestore_service.dart';

class ProgressScreen extends StatelessWidget {
  ProgressScreen({super.key});
  final _service = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mi Progreso')),
      body: StreamBuilder<List<Tarea>>(
        stream: _service.obtenerTareas(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final tareas = snapshot.data ?? [];
          if (tareas.isEmpty) {
            return const Center(child: Text('Aún no hay tareas registradas'));
          }

          // Agrupa las tareas usando el nombre de la materia como clave
          final Map<String, List<Tarea>> porMateria = {};
          for (final tarea in tareas) {
            porMateria.putIfAbsent(tarea.materia, () => []).add(tarea);
          }
          final materias = porMateria.keys.toList();

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: materias.length,
            itemBuilder: (context, index) {
              final materia = materias[index];
              final lista = porMateria[materia]!;
              final completadas = lista.where((t) => t.completada).length;
              final progreso = completadas / lista.length;

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(materia, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          Text('$completadas/${lista.length} (${(progreso * 100).toInt()}%)'),
                        ],
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(value: progreso),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}