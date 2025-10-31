import 'package:flutter/material.dart';
import 'package:menudraw/src/navbar.dart';
import 'package:menudraw/src/pantallainicio.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        drawer: NavBar(),
        appBar: AppBar(
          title: Text("Navegación de Drawer App"),
          backgroundColor: const Color.fromARGB(255, 217, 22, 22),
        ),
        body: Center(
          child: Text("Página Principal", style: TextStyle(fontSize: 50.0)),
        ),
      ),
      
      routes: {
        '/inicio': (context) => PantallaInicio(),
       
      },
    );
  }
}
