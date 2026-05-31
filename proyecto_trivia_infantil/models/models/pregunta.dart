class Pregunta {
  String categoria;
  String pregunta;
  List<String> opciones;
  String correcta;

  Pregunta({
    required this.categoria,
    required this.pregunta,
    required this.opciones,
    required this.correcta,
  });
}