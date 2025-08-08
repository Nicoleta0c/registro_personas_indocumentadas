class Persona {
  int? id;
  String nombre;
  int edad;
  String fechaHora;
  String descripcion;

  Persona({
    this.id,
    required this.nombre,
    required this.edad,
    required this.fechaHora,
    required this.descripcion,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'edad': edad,
      'fecha_hora': fechaHora,
      'descripcion': descripcion,
    };
  }

  factory Persona.fromMap(Map<String, dynamic> map) {
    return Persona(
      id: map['id'],
      nombre: map['nombre'],
      edad: map['edad'],
      fechaHora: map['fecha_hora'],
      descripcion: map['descripcion'],
    );
  }
}
