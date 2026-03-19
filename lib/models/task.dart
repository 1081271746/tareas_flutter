class Task {
  String id;
  String titulo;
  String descripcion;
  String categoria;
  DateTime fecha;
  bool completada;
  String? archivoUrl;

  Task({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.categoria,
    required this.fecha,
    required this.completada,
    this.archivoUrl,
  });

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      titulo: map['titulo'],
      descripcion: map['descripcion'] ?? '',
      categoria: map['categoria'],
      fecha: DateTime.parse(map['fecha']),
      completada: map['completada'],
      archivoUrl: map['archivo_url'],
    );
  }
}