import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:mvvm_app/data/repositories/mis_productos_repository.dart';
import 'package:mvvm_app/domain/models/producto_campesino.dart';

class MisProductosViewModel extends ChangeNotifier {
  MisProductosViewModel(MisProductosRepository repository, {required String uid}) {
    _suscripcion = repository.observarPorDueno(uid).listen(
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

  late final StreamSubscription<List<ProductoCampesino>> _suscripcion;

  List<ProductoCampesino> _productos = const [];
  bool _cargando = true;
  String? _error;

  List<ProductoCampesino> get productos => _productos;
  bool get cargando => _cargando;
  String? get error => _error;

  @override
  void dispose() {
    unawaited(_suscripcion.cancel());
    super.dispose();
  }
}