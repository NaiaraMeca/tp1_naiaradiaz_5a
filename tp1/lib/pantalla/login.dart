import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});


  @override
  State<LoginPage> createState() => _LoginPageState();
}


class _LoginPageState extends State<LoginPage> {
  final TextEditingController usuarioController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();


  final String us = 'ejusua'; // USUARIO NECESARIO
  final String contra = 'ejcontra'; // CONTRA NECESARIA
  String indi = ''; // 


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Bienvenido",
              style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 50),


            // USUARIO
            SizedBox(
              width: 300,
              child: TextField(
                controller: usuarioController,
                decoration: const InputDecoration(
                  hintText: 'Ingrese su usuario',
                ),
              ),
            ),
            const SizedBox(height: 20),


            // CONTRASEÑA
            SizedBox(
              width: 300,
              child: TextField(
                controller: passwordController,
                obscureText: true, // ESCONDEMOS LA CLAVE
                decoration: const InputDecoration(
                  hintText: 'Ingrese su contraseña',
                ),
              ),
            ),
            const SizedBox(height: 40),


            SizedBox(
              width: 250,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  String usuario = usuarioController.text;
                  String password = passwordController.text;


                  // CHEQUEO CASILLAS
                  if (usuario.isEmpty || password.isEmpty) {
                    indi = 'Ingresar usuario y/o contraseña';
                  } else if (usuario == us && password == contra) {
                    indi = 'Iniciando sesión...';
                    context.push('/home'); // SI ES CORRECTO VAMOS A HOME
                  } else {
                    indi = 'Usuario y/o contraseña incorrectos';
                  }


                  // Mostramos el cartelito abajo con la variable "indi"
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(indi)));
                },
                child: const Text(
                  "Iniciar Sesión",
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}





