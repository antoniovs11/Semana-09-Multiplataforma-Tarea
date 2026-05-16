import 'package:flutter/material.dart';
import 'modelo_libro.dart';
import 'api_service.dart';

class FormularioPage extends StatefulWidget {
  final Libro? libro;

  const FormularioPage({super.key, this.libro});

  @override
  State<FormularioPage> createState() => _FormularioPageState();
}

class _FormularioPageState extends State<FormularioPage> {
  final _formKey = GlobalKey<FormState>();

  final _tituloCtrl = TextEditingController();
  final _autorCtrl = TextEditingController();
  final _precioCtrl = TextEditingController();
  final _stockCtrl = TextEditingController();

  final ApiService api = ApiService();

  bool cargando = false;

  @override
  void initState() {
    super.initState();

    if (widget.libro != null) {
      _tituloCtrl.text = widget.libro!.titulo;
      _autorCtrl.text = widget.libro!.autor;
      _precioCtrl.text = widget.libro!.precio.toString();
      _stockCtrl.text = widget.libro!.stock.toString();
    }
  }

  Future guardar() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        cargando = true;
      });

      Libro libro = Libro(
        id: widget.libro?.id,

        titulo: _tituloCtrl.text,

        autor: _autorCtrl.text,

        precio: double.parse(_precioCtrl.text),

        stock: int.parse(_stockCtrl.text),
      );

      bool ok;

      if (widget.libro == null) {
        ok = await api.crearLibro(libro);
      } else {
        ok = await api.editarLibro(widget.libro!.id!, libro);
      }

      setState(() {
        cargando = false;
      });

      if (ok) {
        Navigator.pop(context, true);
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Error')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.libro == null ? 'Nuevo Libro' : 'Editar Libro'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Form(
          key: _formKey,

          child: ListView(
            children: [
              TextFormField(
                controller: _tituloCtrl,

                decoration: const InputDecoration(labelText: 'Título'),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingrese título';
                  }

                  return null;
                },
              ),

              TextFormField(
                controller: _autorCtrl,

                decoration: const InputDecoration(labelText: 'Autor'),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingrese autor';
                  }

                  return null;
                },
              ),

              TextFormField(
                controller: _precioCtrl,

                keyboardType: TextInputType.number,

                decoration: const InputDecoration(labelText: 'Precio'),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingrese precio';
                  }

                  return null;
                },
              ),

              TextFormField(
                controller: _stockCtrl,

                keyboardType: TextInputType.number,

                decoration: const InputDecoration(labelText: 'Stock'),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingrese stock';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: cargando ? null : guardar,

                child: cargando
                    ? const CircularProgressIndicator()
                    : const Text('Guardar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
