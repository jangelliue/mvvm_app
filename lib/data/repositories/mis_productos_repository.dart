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
}