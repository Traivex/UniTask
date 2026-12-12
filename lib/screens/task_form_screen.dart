import 'package:flutter/material.dart';
import '../models/tarea.dart';
import '../services/firestore_service.dart';
import '../services/notification_service.dart';

class TaskFormScreen extends StatefulWidget {
  const TaskFormScreen({super.key});

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  final _tituloCtrl = TextEditingController();
  final _materiaCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  DateTime _fechaLimite = DateTime.now().add(const Duration(days: 1));
  final _service = FirestoreService();

  Future<void> _seleccionarFecha() async {
    final elegida = await showDatePicker(
      context: context,
      initialDate: _fechaLimite,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (elegida != null) {
      setState(() => _fechaLimite = elegida);
    }
  }

  Future<void> _guardar() async {
    if (mounted) Navigator.pop(context);
    final materia = _materiaCtrl.text.trim().isEmpty ? 'General' : _materiaCtrl.text.trim();
final id = await _service.agregarTarea(Tarea(
  titulo: _tituloCtrl.text.trim(),
  descripcion: _descCtrl.text.trim(),
  materia: materia,
  fechaLimite: _fechaLimite,
));
await NotificationService.mostrarRecordatorio(id.hashCode, _tituloCtrl.text.trim(), materia);
  }

  @override
  void dispose() {
    _tituloCtrl.dispose();
    _materiaCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nueva Tarea')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(controller: _tituloCtrl, decoration: const InputDecoration(labelText: 'Título')),
            TextField(controller: _materiaCtrl, decoration: const InputDecoration(labelText: 'Materia')),
            TextField(controller: _descCtrl, decoration: const InputDecoration(labelText: 'Descripción')),
            const SizedBox(height: 16),
            ListTile(
              title: Text('Entrega: ${_fechaLimite.day}/${_fechaLimite.month}/${_fechaLimite.year}'),
              trailing: const Icon(Icons.calendar_today),
              onTap: _seleccionarFecha,
            ),
            const SizedBox(height: 24),
            ElevatedButton(onPressed: _guardar, child: const Text('Guardar tarea')),
          ],
        ),
      ),
    );
  }
}