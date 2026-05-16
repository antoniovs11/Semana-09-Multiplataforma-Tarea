import 'dart:convert';
import 'package:http/http.dart' as http;
import 'modelo_libro.dart';

class ApiService {
  static const String baseUrl = 'http://192.168.1.4:8000/api/libros/';

  Future<List<Libro>> getLibros() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List data = json.decode(response.body);

      return data.map((e) => Libro.fromJson(e)).toList();
    } else {
      throw Exception('Error al cargar libros');
    }
  }

  Future<bool> crearLibro(Libro libro) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(libro.toJson()),
    );

    return response.statusCode == 201;
  }

  Future<bool> eliminarLibro(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl$id/'));

    return response.statusCode == 204;
  }

  Future<bool> editarLibro(int id, Libro libro) async {
    final response = await http.put(
      Uri.parse('$baseUrl$id/'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(libro.toJson()),
    );

    return response.statusCode == 200;
  }
}
