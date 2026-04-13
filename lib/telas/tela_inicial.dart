import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_teste/telas/tela_dois.dart';
import 'package:flutter_teste/telas/widget_de_botao.dart';
import 'package:flutter_teste/telas/widget_de_texto.dart';

class TelaInicial extends StatelessWidget {
  const TelaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tela Inicial',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepPurple,
      ),

      backgroundColor: Colors.deepPurple[100],

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /*
            const Text(
              '0',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                backgroundColor: Colors.yellow,
              ),
            ),
            const SizedBox(height: 20),
            
            ),*/
            MyWidget(key: ValueKey('widget1')),
            MyWidget2(key: ValueKey('widget2')),
            MyWidget(),
            MyWidget2(),
            WidgetDeBotao(),

            //const SizedBox(height: 20),
          ],
        ),
      ),
      extendBody: true,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => TelaDois()),
          );
        },
        child: const Icon(Icons.add_shopping_cart),
        shape: const CircleBorder(),
      ),
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        color: Theme.of(context).colorScheme.primary,
        child: IconTheme(
          data: IconThemeData(color: Theme.of(context).colorScheme.onPrimary),
          child: Padding(padding: const EdgeInsets.all(8.0)),
        ),
      ),
    );
  }
}
