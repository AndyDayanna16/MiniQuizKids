import 'package:flutter/material.dart';
import '../data/preguntas.dart';
import 'resultado_screen.dart';
class QuizScreen extends StatefulWidget {

  final String categoria;

  QuizScreen({required this.categoria});

  @override
  State<QuizScreen> createState() =>
      _QuizScreenState();
}

class _QuizScreenState
    extends State<QuizScreen> {

  int preguntaActual = 0;
  int puntos = 0;


  int vidas = 3;

  late List preguntasCategoria;

  @override
  void initState() {
    super.initState();

    preguntasCategoria =
        preguntas.where((pregunta) {

      return pregunta["categoria"] ==
          widget.categoria;

    }).toList();
  }


  void responder(String respuesta) {

    if (respuesta ==
        preguntasCategoria[preguntaActual]
        ["correcta"]) {

      puntos++;

    } else {

      vidas--;
    }


    if (vidas == 0) {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              ResultadoScreen(
                puntos: puntos,
                total:
                preguntasCategoria.length,
              ),
        ),
      );

      return;
    }


    if (preguntaActual <
        preguntasCategoria.length - 1) {

      setState(() {
        preguntaActual++;
      });

    } else {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              ResultadoScreen(
                puntos: puntos,
                total:
                preguntasCategoria.length,
              ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {


    if (preguntasCategoria.isEmpty) {

      return Scaffold(

        appBar: AppBar(),

        body: Center(

          child: Text(
            "No hay preguntas",
            style: TextStyle(fontSize: 28),
          ),
        ),
      );
    }

    var pregunta =
    preguntasCategoria[preguntaActual];

    return Scaffold(

      appBar: AppBar(
        title: Text(widget.categoria),
        backgroundColor: Colors.green,
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [


            Text(
              "❤️ Vidas: $vidas",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),

            SizedBox(height: 25),


            Text(
              pregunta["pregunta"],
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 40),


            ...pregunta["opciones"]
                .map<Widget>((opcion) {

              return Container(

                width: double.infinity,

                margin:
                EdgeInsets.only(bottom: 20),

                child: ElevatedButton(

                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor:
                    Colors.orange,
                    padding:
                    EdgeInsets.all(18),
                  ),

                  onPressed: () {
                    responder(opcion);
                  },

                  child: Text(
                    opcion,
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                    ),
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}