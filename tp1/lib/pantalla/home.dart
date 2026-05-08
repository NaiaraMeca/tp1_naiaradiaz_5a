import 'package:flutter/material.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});


  @override
  Widget build(BuildContext context) {
    return const Scaffold( 
      body: Center(
        child: Text(
          "Bienvenido",
          style: TextStyle(
            fontSize: 70,
            color: Color.fromARGB(255, 163, 104, 168),
            fontWeight: FontWeight.bold,
            fontFamily: 'Pirata One',          ),
        ),
      ),
    );
  }
}

