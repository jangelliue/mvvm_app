import 'package:cloud_firestore/cloud_firestore.dart';

class MisProductosService {
  final _coleccion =
      FirebaseFirestore.instance.collection('productos_campesinos');

  Stream<QuerySnapshot<Map<String, dynamic>>> observarPorDueno(String uid) {
    return _coleccion.where('duenoId', isEqualTo: uid).snapshots();
  }
}