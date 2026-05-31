import 'package:flutter/material.dart';
import '../data/preguntas.dart';

class CrudScreen extends StatefulWidget {

  @override
  State<CrudScreen> createState() =>
      _CrudScreenState();
}

class _CrudScreenState
    extends State<CrudScreen> {

  TextEditingController preguntaController =
  TextEditingController();

  TextEditingController opcion1Controller =
  TextEditingController();

  TextEditingController opcion2Controller =
  TextEditingController();

  TextEditingController opcion3Controller =
  TextEditingController();

  TextEditingController correctaController =
  TextEditingController();

  int? indiceEditar;

  void guardarPregunta() {

    if (preguntaController.text.isEmpty ||
        opcion1Controller.text.isEmpty ||
        opcion2Controller.text.isEmpty ||
        opcion3Controller.text.isEmpty ||
        correctaController.text.isEmpty) {
      return;
    }

    Map<String, dynamic> nuevaPregunta = {

      "categoria": "Personalizadas",

      "pregunta":
      preguntaController.text,

      "opciones": [

        opcion1Controller.text,
        opcion2Controller.text,
        opcion3Controller.text,
      ],

      "correcta":
      correctaController.text,
    };

    setState(() {

      if (indiceEditar == null) {

        preguntas.add(nuevaPregunta);

      } else {

        preguntas[indiceEditar!] =
            nuevaPregunta;

        indiceEditar = null;
      }
    });

    preguntaController.clear();
    opcion1Controller.clear();
    opcion2Controller.clear();
    opcion3Controller.clear();
    correctaController.clear();
  }

  void eliminarPregunta(int index) {

    setState(() {
      preguntas.removeAt(index);
    });
  }

  void editarPregunta(int index) {

    preguntaController.text =
    preguntas[index]["pregunta"];

    opcion1Controller.text =
    preguntas[index]["opciones"][0];

    opcion2Controller.text =
    preguntas[index]["opciones"][1];

    opcion3Controller.text =
    preguntas[index]["opciones"][2];

    correctaController.text =
    preguntas[index]["correcta"];

    indiceEditar = index;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("CRUD Preguntas"),
        backgroundColor: Colors.green,
      ),

      body: SingleChildScrollView(

        child: Padding(
          padding: EdgeInsets.all(20),

          child: Column(
            children: [

              TextField(
                controller: preguntaController,
                decoration: InputDecoration(
                  labelText: "Pregunta",
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 15),

              TextField(
                controller: opcion1Controller,
                decoration: InputDecoration(
                  labelText: "Opción 1",
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 15),

              TextField(
                controller: opcion2Controller,
                decoration: InputDecoration(
                  labelText: "Opción 2",
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 15),

              TextField(
                controller: opcion3Controller,
                decoration: InputDecoration(
                  labelText: "Opción 3",
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 15),

              TextField(
                controller: correctaController,
                decoration: InputDecoration(
                  labelText:
                  "Respuesta correcta",
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 20),

              SizedBox(

                width: double.infinity,

                child: ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: EdgeInsets.all(16),
                  ),

                  onPressed: guardarPregunta,

                  child: Text(

                    indiceEditar == null
                        ? "GUARDAR"
                        : "ACTUALIZAR",

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 30),

              ListView.builder(

                shrinkWrap: true,

                physics:
                NeverScrollableScrollPhysics(),

                itemCount: preguntas.length,

                itemBuilder: (context, index) {

                  return Card(

                    child: ListTile(

                      title: Text(
                        preguntas[index]["pregunta"],
                      ),

                      subtitle: Text(
                        "✔ ${preguntas[index]["correcta"]}",
                      ),

                      trailing: Row(

                        mainAxisSize: MainAxisSize.min,

                        children: [

                          IconButton(

                            icon: Icon(
                              Icons.edit,
                              color: Colors.blue,
                            ),

                            onPressed: () {
                              editarPregunta(index);
                            },
                          ),

                          IconButton(

                            icon: Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),

                            onPressed: () {
                              eliminarPregunta(index);
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}