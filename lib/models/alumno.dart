class Alumno {
  String nombre;
  String apellido;
  String dni;
  String grado;

  Alumno({
    required this.nombre,
    required this.apellido,
    required this.dni,
    required this.grado,
  });
}

final List<Alumno> alumnosList = [];