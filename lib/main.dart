import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:mvvm_app/data/repositories/cuenta_repository.dart';
import 'package:mvvm_app/data/repositories/productos_repository.dart';
import 'package:mvvm_app/data/services/auth_service.dart';
import 'package:mvvm_app/data/services/productos_service.dart';
import 'package:mvvm_app/firebase_options.dart';
import 'package:mvvm_app/ui/cuenta/view_models/cuenta_view_model.dart';
import 'package:mvvm_app/ui/cuenta/widgets/cuenta_pantalla.dart';
import 'package:mvvm_app/ui/productos/view_models/productos_view_model.dart';
import 'package:mvvm_app/ui/productos/widgets/productos_pantalla.dart';
import 'package:mvvm_app/data/repositories/mis_productos_repository.dart';
import 'package:mvvm_app/data/services/mis_productos_service.dart';
import 'package:mvvm_app/ui/mis_productos/view_models/mis_productos_view_model.dart';
import 'package:mvvm_app/ui/mis_productos/widgets/mis_productos_pantalla.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final auth = AuthService();

  runApp(
    MaterialApp(
      home: MainApp(
        productos: ProductosRepository(ProductosService()),
        cuenta: CuentaRepository(auth),
        auth: auth,
        misProductos: MisProductosRepository(MisProductosService()),
      ),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({
    super.key,
    required this.productos,
    required this.cuenta,
    required this.auth,
    required this.misProductos,
  });

  final ProductosRepository productos;
  final CuentaRepository cuenta;
  final AuthService auth;
  final MisProductosRepository misProductos;

  void abrir(BuildContext context, Widget pantalla) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => pantalla));
  }

  Future<void> abrirMisProductos(BuildContext context) async {
  String? uid;

  try {
    uid = (await auth.sesion().first)?.uid;
  } catch (_) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('No se pudo consultar la sesión.')),
    );
    return;
  }

  if (!context.mounted) return;

  if (uid == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Inicia sesión para ver tus productos.')),
    );
    return;
  }

  abrir(
    context,
    MisProductosPantalla(
      viewModel: MisProductosViewModel(misProductos, uid: uid),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('mvvm_app')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Cuenta'),
            onTap: () => abrir(
              context,
              CuentaPantalla(viewModel: CuentaViewModel(cuenta)),
            ),
          ),
          ListTile(
            title: const Text('Productos en la nube'),
            onTap: () => abrir(
              context,
              ProductosPantalla(viewModel: ProductosViewModel(productos)),
            ),            
          ),
          ListTile(
            title: const Text('Mis productos campesino'),
            onTap: () => abrirMisProductos(context),
          ),
        ],
      ),
    );
  }
}