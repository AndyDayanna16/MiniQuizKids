import 'package:flutter/material.dart';
import 'home_screen.dart';

class ResultadoScreen extends StatelessWidget {

  final int puntos;
  final int total;

  ResultadoScreen({
    required this.puntos,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Center(

        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Icon(
              Icons.emoji_events,
              size: 140,
              color: Colors.amber,
            ),

            SizedBox(height: 20),

            Text(
              "¡Terminaste!",
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            Text(
              "Puntos: $puntos / $total",
              style: TextStyle(
                fontSize: 28,
              ),
            ),

            SizedBox(height: 40),

            ElevatedButton(

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                padding: EdgeInsets.all(18),
              ),

              onPressed: () {

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        HomeScreen(),
                  ),
                );
              },

              child: Text(
                "VOLVER",
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}