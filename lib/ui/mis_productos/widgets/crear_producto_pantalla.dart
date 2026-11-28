import 'package:flutter/material.dart';
import 'package:mvvm_app/domain/models/producto_campesino.dart';
import 'package:mvvm_app/ui/mis_productos/view_models/mis_productos_view_model.dart';

class CrearProductoPantalla extends StatefulWidget {
  const CrearProductoPantalla({
    super.key,
    required this.viewModel,
    this.producto,
  });

  final MisProductosViewModel viewModel;
  final ProductoCampesino? producto;

  @override
  State<CrearProductoPantalla> createState() => _CrearProductoPantallaState();
}

class _CrearProductoPantallaState extends State<CrearProductoPantalla> {
  late final TextEditingController _nombre;
  late final TextEditingController _precio;
  late final TextEditingController _unidad;
  late final TextEditingController _stock;
  late final TextEditingController _descripcion;

  bool _intentoGuardar = false;

  bool get _editando => widget.producto != null;

  @override
  void initState() {
    super.initState();
    final producto = widget.producto;
    _nombre = TextEditingController(text: producto?.nombre ?? '');
    _precio = TextEditingController(text: producto?.precio.toString() ?? '');
    _unidad = TextEditingController(text: producto?.unidad ?? '');
    _stock = TextEditingController(text: producto?.stock.toString() ?? '');
    _descripcion = TextEditingController(text: producto?.descripcion ?? '');
  }

  Future<void> _guardar() async {
    setState(() => _intentoGuardar = true);

    final producto = widget.producto;
    final guardado = producto == null
        ? await widget.viewModel.crear(
            nombre: _nombre.text,
            precio: _precio.text,
            unidad: _unidad.text,
            stock: _stock.text,
            descripcion: _descripcion.text,
          )
        : await widget.viewModel.actualizar(
            id: producto.id,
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
          appBar: AppBar(
            title: Text(_editando ? 'Editar producto' : 'Nuevo producto'),
          ),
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