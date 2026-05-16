import 'package:flutter/material.dart';
import 'api_service.dart';
import 'modelo_libro.dart';
import 'formulario.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Libros',

      theme: ThemeData(primarySwatch: Colors.blue),

      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ApiService api = ApiService();

  late Future<List<Libro>> libros;

  @override
  void initState() {
    super.initState();

    cargarDatos();
  }

  void cargarDatos() {
    libros = api.getLibros();
  }

  Future eliminar(int id) async {
    await api.eliminarLibro(id);

    setState(() {
      cargarDatos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lista de Libros')),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),

        onPressed: () async {
          final resultado = await Navigator.push(
            context,

            MaterialPageRoute(builder: (_) => const FormularioPage()),
          );

          if (resultado == true) {
            setState(() {
              cargarDatos();
            });
          }
        },
      ),

      body: FutureBuilder<List<Libro>>(
        future: libros,

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final data = snapshot.data!;

          if (data.isEmpty) {
            return const Center(child: Text('No hay libros'));
          }

          return ListView.builder(
            itemCount: data.length,

            itemBuilder: (context, index) {
              final libro = data[index];

              return Card(
                child: ListTile(
                  title: Text(libro.titulo),

                  subtitle: Text(
                    'Autor: ${libro.autor}\n'
                    'Precio: ${libro.precio}\n'
                    'Stock: ${libro.stock}',
                  ),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,

                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),

                        onPressed: () async {
                          final resultado = await Navigator.push(
                            context,

                            MaterialPageRoute(
                              builder: (_) => FormularioPage(libro: libro),
                            ),
                          );

                          if (resultado == true) {
                            setState(() {
                              cargarDatos();
                            });
                          }
                        },
                      ),

                      IconButton(
                        icon: const Icon(Icons.delete),

                        onPressed: () {
                          eliminar(libro.id!);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
