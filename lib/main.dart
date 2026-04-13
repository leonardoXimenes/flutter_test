import 'package:flutter/material.dart';
import 'package:flutter_teste/telas/tela_inicial.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      //debugShowCheckedModeBanner é uma propriedade do MaterialApp que serve para esconder a faixa de debug
      ////que aparece no canto superior direito da tela quando o app está em modo de desenvolvimento.
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const TelaInicial(),
      //Em home, a gente vai colocar a tela que a gente quer que seja a primeira tela do nosso app, ou seja, a tela inicial.
    );
  }
}
