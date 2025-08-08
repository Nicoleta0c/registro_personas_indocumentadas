class Agente {
  int id;
  String nombre;
  String matricula;
  String frase;
  String urlFoto;

  Agente({
    required this.id,
    required this.nombre,
    required this.matricula,
    required this.frase,
    required this.urlFoto,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'matricula': matricula,
      'frase': frase,
      'urlFoto': urlFoto,
    };
  }

  factory Agente.fromMap(Map<String, dynamic> map) {
    return Agente(
      id: map['id'],
      nombre: map['nombre'],
      matricula: map['matricula'],
      frase: map['frase'],
      urlFoto: map['urlFoto'],
    );
  }
}
