import 'package:mvvm_app/data/services/mis_productos_service.dart';
import 'package:mvvm_app/domain/models/producto_campesino.dart';

class MisProductosRepository {
  MisProductosRepository(this._service);

  final MisProductosService _service;

  Stream<List<ProductoCampesino>> observarPorDueno(String uid) {
    return _service.observarPorDueno(uid).map(
      (resultado) => [
        for (final doc in resultado.docs) ProductoCampesino.fromDoc(doc),
      ],
    );
  }

  Future<void> crear({
    required String duenoId,
    required String nombre,
    required int precio,
    required String unidad,
    required int stock,
    required String descripcion,
  }) {
    return _service.crear(
      duenoId: duenoId,
      nombre: nombre,
      precio: precio,
      unidad: unidad,
      stock: stock,
      descripcion: descripcion,
    );
  }

  Future<void> actualizar({
    required String id,
    required String nombre,
    required int precio,
    required String unidad,
    required int stock,
    required String descripcion,
  }) {
    return _service.actualizar(
      id: id,
      nombre: nombre,
      precio: precio,
      unidad: unidad,
      stock: stock,
      descripcion: descripcion,
    );
  }

  Future<void> eliminar(String id) {
    return _service.eliminar(id);
  }
}