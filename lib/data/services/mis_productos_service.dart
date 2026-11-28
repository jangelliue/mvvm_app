import 'package:cloud_firestore/cloud_firestore.dart';

class MisProductosService {
  final _coleccion =
      FirebaseFirestore.instance.collection('productos_campesinos');

  Stream<QuerySnapshot<Map<String, dynamic>>> observarPorDueno(String uid) {
    return _coleccion.where('duenoId', isEqualTo: uid).snapshots();
  }

  Future<void> crear({
    required String duenoId,
    required String nombre,
    required int precio,
    required String unidad,
    required int stock,
    required String descripcion,
  }) async {
    final datos = <String, dynamic>{
      'duenoId': duenoId,
      'nombre': nombre,
      'precio': precio,
      'unidad': unidad,
      'stock': stock,
      'descripcion': descripcion,
    };

    await _coleccion.add(datos);
  }

  Future<void> actualizar({
    required String id,
    required String nombre,
    required int precio,
    required String unidad,
    required int stock,
    required String descripcion,
  }) async {
    final datos = <String, dynamic>{
      'nombre': nombre,
      'precio': precio,
      'unidad': unidad,
      'stock': stock,
      'descripcion': descripcion,
    };

    await _coleccion.doc(id).update(datos);
  }

  Future<void> eliminar(String id) async {
    await _coleccion.doc(id).delete();
  }
}