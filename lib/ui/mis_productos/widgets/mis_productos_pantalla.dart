import 'package:flutter/material.dart';
import 'package:mvvm_app/ui/mis_productos/view_models/mis_productos_view_model.dart';
import 'package:mvvm_app/ui/mis_productos/widgets/crear_producto_pantalla.dart';

class MisProductosPantalla extends StatefulWidget {
  const MisProductosPantalla({super.key, required this.viewModel});

  final MisProductosViewModel viewModel;

  @override
  State<MisProductosPantalla> createState() => _MisProductosPantallaState();
}

class _MisProductosPantallaState extends State<MisProductosPantalla> {
  @override
  void dispose() {
    widget.viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.viewModel;

    return Scaffold(
      appBar: AppBar(title: const Text('Mis productos campesino')),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Nuevo producto',
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => CrearProductoPantalla(viewModel: vm),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: ListenableBuilder(
        listenable: vm,
        builder: (context, _) {
          final error = vm.error;
          final productos = vm.productos;

          if (vm.cargando) {
            return const Center(child: CircularProgressIndicator());
          }

          if (error != null) {
            return Center(child: Text(error));
          }

          if (productos.isEmpty) {
            return const Center(
              child: Text('Aún no tienes productos publicados.'),
            );
          }

          return ListView.builder(
            itemCount: productos.length,
            itemBuilder: (context, index) {
              final producto = productos[index];

              return ListTile(
                title: Text(producto.nombre),
                subtitle: Text('Stock: ${producto.stock} ${producto.unidad}'),
                trailing: Text('\$${producto.precio}'),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => CrearProductoPantalla(
                        viewModel: vm,
                        producto: producto,
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}