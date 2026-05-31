import 'package:flutter/material.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen> {

  double tamanio = 50;

  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(milliseconds: 500), () {

      setState(() {
        tamanio = 140;
      });
    });

    Future.delayed(Duration(seconds: 3), () {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => HomeScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Container(

        decoration: BoxDecoration(

          gradient: LinearGradient(
            colors: [
              Colors.pink.shade200,
              Colors.orange.shade200,
              Colors.yellow.shade200,
            ],
          ),
        ),

        child: Center(

          child: Column(
            mainAxisAlignment:
            MainAxisAlignment.center,

            children: [

              AnimatedContainer(

                duration: Duration(seconds: 1),

                child: Icon(
                  Icons.star,
                  size: tamanio,
                  color: Colors.white,
                ),
              ),

              SizedBox(height: 20),

              Text(
                "MiniQuiz Kids",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              SizedBox(height: 20),

              CircularProgressIndicator(
                color: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
