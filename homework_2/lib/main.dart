import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Poke App",
      theme: ThemeData(primarySwatch: Colors.red),
      home: PokeHomePage(),
    );
  }
}

class PokeHomePage extends StatelessWidget {
  final List<Map<String, String>> pokemons = [
    {'name': 'Bulbasaur', 'image': 'assets/1.jpg'},
    {'name': 'Ivysaur', 'image': 'assets/2.jpg'},
    {'name': 'Venusaur', 'image': 'assets/3.jpg'},
    {'name': 'Charmander', 'image': 'assets/4.jpg'},
    {'name': 'Charrmeleon', 'image': 'assets/5.jpg'},
    {'name': 'Chariard', 'image': 'assets/6.jpg'},
    {'name': 'Squirtle', 'image': 'assets/7.jpg'},
    {'name': 'Wartortle', 'image': 'assets/8.jpg'},
    {'name': 'Bulbasaur', 'image': 'assets/9.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Poke App'), backgroundColor: Colors.amber),
      body: Padding(
        padding: EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: pokemons.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 3 / 4,
          ),
          itemBuilder: (context, index) {
            final pokemon = pokemons[index];
            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Image.asset(pokemon['image']!, fit: BoxFit.contain),
                  ),
                  SizedBox(height: 8),
                  Text(
                    pokemon['name']!,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
