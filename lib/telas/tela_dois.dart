import 'package:flutter/material.dart';

class TelaDois extends StatelessWidget {
  const TelaDois({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tela Dois', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple,
      ),

      body: const Center(
        child: Text(
          'Tela Dois',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),

      extendBody: true,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pop(context);
        },
        child: const Icon(Icons.home),
        shape: const CircleBorder(),
      ),
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        color: Theme.of(context).colorScheme.primary,
        //notchMargin: 6.0,
        child: IconTheme(
          data: IconThemeData(color: Theme.of(context).colorScheme.onPrimary),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(onPressed: () {}, icon: Icon(Icons.home)),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.add_shopping_cart_outlined),
                ),
                const SizedBox(width: 40), // Espaço para o botão flutuante
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.shopping_bag_outlined),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.shopping_basket_outlined),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
