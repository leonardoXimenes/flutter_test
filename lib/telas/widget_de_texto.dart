import 'package:flutter/material.dart';

const cor_de_fundo_A = Colors.blue;
const cor_de_fundo_B = Colors.red;
const cor_de_fundo_C = Colors.green;

class MyWidget extends StatelessWidget {
  final String texto_A = 'Olá, ';
  final String text_B = 'mundo!!!!';
  final String texto_C = 'Flutter é vida!!!';
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Center(
        child: Text(
          texto_A + text_B,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            backgroundColor: cor_de_fundo_A,
          ),
        ),
      ),
    );
  }
}

class MyWidget2 extends StatelessWidget {
  const MyWidget2({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Center(
        child: Text(
          MyWidget().text_B + MyWidget().texto_A,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            backgroundColor: cor_de_fundo_B,
          ),
        ),
      ),
    );
  }
}

class MyWidget3 extends StatelessWidget {
  const MyWidget3({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(
              MyWidget().texto_C,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                backgroundColor: cor_de_fundo_C,
              ),
            ),
            //const SizedBox(height: 20),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: SizedBox(
                  width: 100,
                  height: 100,
                  child: ColoredBox(color: Colors.black),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
