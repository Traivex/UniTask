import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/tarea.dart';

class FirestoreService {
  final CollectionReference _tareasRef =
      FirebaseFirestore.instance.collection('tareas');

  // CREATE: Agregar una nueva tarea
 Future<String> agregarTarea(Tarea tarea) async {
  final doc = await _tareasRef.add(tarea.toMap());
  return doc.id;
}
  // READ: Leer tareas ordenadas por fecha límite
  Stream<List<Tarea>> obtenerTareas() {
    return _tareasRef.orderBy('fechaLimite').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => Tarea.fromFirestore(doc)).toList();
    });
  }

  // UPDATE: Marcar o desmarcar como completada
  Future<void> actualizarEstado(String id, bool completada) {
    return _tareasRef.doc(id).update({'completada': completada});
  }

  // DELETE: Eliminar una tarea
  Future<void> eliminarTarea(String id) {
    return _tareasRef.doc(id).delete();
  }
}