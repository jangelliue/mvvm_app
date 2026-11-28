import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:mvvm_app/data/repositories/mis_productos_repository.dart';
import 'package:mvvm_app/domain/models/producto_campesino.dart';

class MisProductosViewModel extends ChangeNotifier {
  MisProductosViewModel(this._repository, {required this._uid}) {
    _suscripcion = _repository.observarPorDueno(_uid).listen(
      (lista) {
        _productos = List<ProductoCampesino>.unmodifiable(lista);
        _cargando = false;
        _error = null;
        notifyListeners();
      },
      onError: (Object error) {
        _cargando = false;
        _error = 'No se pudieron cargar tus productos.';
        notifyListeners();
      },
    );
  }

  final MisProductosRepository _repository;
  final String _uid;

  late final StreamSubscription<List<ProductoCampesino>> _suscripcion;

  List<ProductoCampesino> _productos = const [];
  bool _cargando = true;
  String? _error;
  bool _guardando = false;
  bool _cerrado = false;
  String? _errorGuardado;
  String? _errorEliminar;

  List<ProductoCampesino> get productos => _productos;
  bool get cargando => _cargando;
  String? get error => _error;
  bool get guardando => _guardando;
  String? get errorGuardado => _errorGuardado;
  String? get errorEliminar => _errorEliminar;

  Future<bool> crear({
    required String nombre,
    required String precio,
    required String unidad,
    required String stock,
    required String descripcion,
  }) {
    return _guardar(
      nombre: nombre,
      precio: precio,
      unidad: unidad,
      stock: stock,
      descripcion: descripcion,
    );
  }

  Future<bool> actualizar({
    required String id,
    required String nombre,
    required String precio,
    required String unidad,
    required String stock,
    required String descripcion,
  }) {
    return _guardar(
      id: id,
      nombre: nombre,
      precio: precio,
      unidad: unidad,
      stock: stock,
      descripcion: descripcion,
    );
  }

  Future<bool> eliminar(String id) async {
    if (_guardando || _cerrado) return false;

    _guardando = true;
    _errorEliminar = null;
    notifyListeners();

    try {
      await _repository.eliminar(id);
      return true;
    } catch (_) {
      _errorEliminar = 'No se pudo eliminar el producto.';
      return false;
    } finally {
      _guardando = false;
      if (!_cerrado) notifyListeners();
    }
  }

  Future<bool> _guardar({
    String? id,
    required String nombre,
    required String precio,
    required String unidad,
    required String stock,
    required String descripcion,
  }) async {
    if (_guardando || _cerrado) return false;

    final nombreLimpio = nombre.trim();
    final precioNumero = int.tryParse(precio.trim());
    final stockNumero = int.tryParse(stock.trim());

    if (nombreLimpio.isEmpty) {
      _errorGuardado = 'Escribe el nombre del producto.';
      notifyListeners();
      return false;
    }

    if (precioNumero == null || precioNumero <= 0) {
      _errorGuardado = 'El precio debe ser un entero mayor que cero.';
      notifyListeners();
      return false;
    }

    if (stockNumero == null || stockNumero < 0) {
      _errorGuardado = 'El stock debe ser un entero mayor o igual a cero.';
      notifyListeners();
      return false;
    }

    _guardando = true;
    _errorGuardado = null;
    notifyListeners();

    try {
      if (id == null) {
        await _repository.crear(
          duenoId: _uid,
          nombre: nombreLimpio,
          precio: precioNumero,
          unidad: unidad.trim(),
          stock: stockNumero,
          descripcion: descripcion.trim(),
        );
      } else {
        await _repository.actualizar(
          id: id,
          nombre: nombreLimpio,
          precio: precioNumero,
          unidad: unidad.trim(),
          stock: stockNumero,
          descripcion: descripcion.trim(),
        );
      }
      return true;
    } catch (_) {
      _errorGuardado = 'No se pudo guardar el producto.';
      return false;
    } finally {
      _guardando = false;
      if (!_cerrado) notifyListeners();
    }
  }

  @override
  void dispose() {
    _cerrado = true;
    unawaited(_suscripcion.cancel());
    super.dispose();
  }
}