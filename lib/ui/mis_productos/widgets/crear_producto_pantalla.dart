import 'package:flutter/material.dart';
import 'package:mvvm_app/ui/mis_productos/view_models/mis_productos_view_model.dart';

class CrearProductoPantalla extends StatefulWidget {
  const CrearProductoPantalla({super.key, required this.viewModel});

  final MisProductosViewModel viewModel;

  @override
  State<CrearProductoPantalla> createState() => _CrearProductoPantallaState();
}

class _CrearProductoPantallaState extends State<CrearProductoPantalla> {
  final _nombre = TextEditingController();
  final _precio = TextEditingController();
  final _unidad = TextEditingController();
  final _stock = TextEditingController();
  final _descripcion = TextEditingController();

  bool _intentoGuardar = false;

  Future<void> _guardar() async {
    setState(() => _intentoGuardar = true);

    final guardado = await widget.viewModel.crear(
      nombre: _nombre.text,
      precio: _precio.text,
      unidad: _unidad.text,
      stock: _stock.text,
      descripcion: _descripcion.text,
    );

    if (!mounted) return;
    if (guardado) Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _nombre.dispose();
    _precio.dispose();
    _unidad.dispose();
    _stock.dispose();
    _descripcion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.viewModel;

    return ListenableBuilder(
      listenable: vm,
      builder: (context, _) {
        final error = _intentoGuardar ? vm.errorGuardado : null;

        return Scaffold(
          appBar: AppBar(title: const Text('Nuevo producto')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextField(
                controller: _nombre,
                decoration: const InputDecoration(labelText: 'Nombre'),
              ),
              TextField(
                controller: _precio,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Precio'),
              ),
              TextField(
                controller: _unidad,
                decoration: const InputDecoration(labelText: 'Unidad'),
              ),
              TextField(
                controller: _stock,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Stock'),
              ),
              TextField(
                controller: _descripcion,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Descripción'),
              ),
              const SizedBox(height: 16),
              if (error != null) Text(error),
              FilledButton(
                onPressed: vm.guardando ? null : _guardar,
                child: Text(vm.guardando ? 'Guardando...' : 'Guardar'),
              ),
            ],
          ),
        );
      },
    );
  }
}