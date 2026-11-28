import 'package:cloud_firestore/cloud_firestore.dart';

class ProductoCampesino {
  const ProductoCampesino({
    required this.id,
    required this.duenoId,
    required this.nombre,
    required this.precio,
    required this.unidad,
    required this.stock,
    required this.descripcion,
  });

  final String id;
  final String duenoId;
  final String nombre;
  final int precio;
  final String unidad;
  final int stock;
  final String descripcion;

  factory ProductoCampesino.fromDoc(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final datos = doc.data();

    if (datos == null) {
      throw StateError('El documento ${doc.id} no tiene datos.');
    }

    return ProductoCampesino(
      id: doc.id,
      duenoId: datos['duenoId'] as String,
      nombre: datos['nombre'] as String,
      precio: datos['precio'] as int,
      unidad: datos['unidad'] as String,
      stock: datos['stock'] as int,
      descripcion: datos['descripcion'] as String,
    );
  }
}