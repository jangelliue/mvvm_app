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

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MaterialApp(
      home: MainApp(
        productos: ProductosRepository(ProductosService()),
        cuenta: CuentaRepository(AuthService()),
      ),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key, required this.productos, required this.cuenta});

  final ProductosRepository productos;
  final CuentaRepository cuenta;

  void abrir(BuildContext context, Widget pantalla) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => pantalla));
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
        ],
      ),
    );
  }
}