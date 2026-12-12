import 'package:cloud_firestore/cloud_firestore.dart';

class Tarea {
  final String id;
  final String titulo;
  final String descripcion;
  final String materia;
  final DateTime fechaLimite;
  final bool completada;

  Tarea({
    this.id = '',
    required this.titulo,
    required this.descripcion,
    required this.materia,
    required this.fechaLimite,
    this.completada = false,
  });

  // De objeto Dart a formato de Firestore
  Map<String, dynamic> toMap() {
    return {
      'titulo': titulo,
      'descripcion': descripcion,
      'materia': materia,
      'fechaLimite': Timestamp.fromDate(fechaLimite),
      'completada': completada,
    };
  }

  // De documento de Firestore a objeto Dart
  factory Tarea.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Tarea(
      id: doc.id,
      titulo: data['titulo'] ?? '',
      descripcion: data['descripcion'] ?? '',
      materia: data['materia'] ?? 'General',
      fechaLimite: (data['fechaLimite'] as Timestamp).toDate(),
      completada: data['completada'] ?? false,
    );
  }
}