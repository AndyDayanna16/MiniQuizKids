import 'package:flutter/material.dart';
import 'category_screen.dart';
import 'crud_screen.dart';

class HomeScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: SafeArea(

        child: Container(

          width: double.infinity,

          decoration: BoxDecoration(

            gradient: LinearGradient(
              colors: [
                Colors.lightBlue.shade200,
                Colors.purple.shade100,
              ],
            ),
          ),

          child: Padding(
            padding: EdgeInsets.all(20),

            child: Column(
              mainAxisAlignment:
              MainAxisAlignment.center,

              children: [

                Icon(
                  Icons.quiz,
                  size: 120,
                  color: Colors.deepPurple,
                ),

                SizedBox(height: 20),

                Text(
                  "MiniQuiz Kids",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  "¡Aprende jugando!",
                  style: TextStyle(
                    fontSize: 22,
                  ),
                ),

                SizedBox(height: 50),

                SizedBox(

                  width: double.infinity,

                  child: ElevatedButton(

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding: EdgeInsets.all(18),
                    ),

                    onPressed: () {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              CategoryScreen(),
                        ),
                      );
                    },

                    child: Text(
                      "JUGAR",
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                SizedBox(

                  width: double.infinity,

                  child: ElevatedButton(

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: EdgeInsets.all(18),
                    ),

                    onPressed: () {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              CrudScreen(),
                        ),
                      );
                    },

                    child: Text(
                      "CRUD PREGUNTAS",
                      style: TextStyle(
                        fontSize: 22,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}