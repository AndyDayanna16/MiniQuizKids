import 'package:flutter/material.dart';
import 'quiz_screen.dart';

class CategoryScreen extends StatelessWidget {

  final List<Map<String, dynamic>> categorias = [

    {
      "nombre": "Animales",
      "emoji": "🐶",
      "color": Colors.orange,
    },

    {
      "nombre": "Frutas",
      "emoji": "🍎",
      "color": Colors.red,
    },

    {
      "nombre": "Colores",
      "emoji": "🎨",
      "color": Colors.purple,
    },

    {
      "nombre": "Números",
      "emoji": "🔢",
      "color": Colors.green,
    },

    {
      "nombre": "Personalizadas",
      "emoji": "✨",
      "color": Colors.teal,
    },
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Categorías"),
        backgroundColor: Colors.pink,
      ),

      body: Padding(
        padding: EdgeInsets.all(16),

        child: GridView.builder(

          itemCount: categorias.length,

          gridDelegate:
          SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
          ),

          itemBuilder: (context, index) {

            return GestureDetector(

              onTap: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        QuizScreen(
                          categoria:
                          categorias[index]["nombre"],
                        ),
                  ),
                );
              },

              child: Container(

                decoration: BoxDecoration(
                  color: categorias[index]["color"],
                  borderRadius:
                  BorderRadius.circular(20),
                ),

                child: Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: [

                    Text(
                      categorias[index]["emoji"],
                      style: TextStyle(
                        fontSize: 50,
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(
                      categorias[index]["nombre"],
                      style: TextStyle(
                        fontSize: 22,
                        color: Colors.white,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
