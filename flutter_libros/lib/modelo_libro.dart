class Libro {
  final int? id;
  final String titulo;
  final String autor;
  final double precio;
  final int stock;

  Libro({
    this.id,
    required this.titulo,
    required this.autor,
    required this.precio,
    required this.stock,
  });

  factory Libro.fromJson(Map<String, dynamic> json) {
    return Libro(
      id: json['id'],
      titulo: json['titulo'],
      autor: json['autor'],
      precio: double.parse(json['precio'].toString()),
      stock: json['stock'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'titulo': titulo, 'autor': autor, 'precio': precio, 'stock': stock};
  }
}
