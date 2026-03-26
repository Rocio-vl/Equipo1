import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Carrusel de imágenes",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const Carrusel(),
    );
  }
}

class Carrusel extends StatefulWidget {
  const Carrusel({super.key});

  @override
  State<Carrusel> createState() => _CarruselState();
}

class _CarruselState extends State<Carrusel> {
  int currentIndex = 0;

  final List<String> imagenes = List.generate(
    3,
    (index) => 'assets/${index + 1}.jpg',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: const Text(
          "Carrusel de imágenes",
          style: TextStyle(color: Colors.red, fontSize: 30),
        ),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          Card(
            child: Column(
              children: [
                Text(
                  "Imagen ${currentIndex + 1}",
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 10),
                Image.asset(
                  imagenes[currentIndex],
                  height: 300,
                  width: 300,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: LinearProgressIndicator(
                    value: (currentIndex + 1) / imagenes.length,
                    backgroundColor: Colors.grey[300],
                    minHeight: 8,
                    color: Colors.blue,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 145),
                  child: Row(
                    children: [
                      TextButton(
                        onPressed: retrocederCarrusel,
                        child: const Text("Retroceder"),
                      ),
                      TextButton(
                        onPressed: avanzarCarrusel,
                        child: const Text("Avanzar"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              imagenes.length,
              (index) => Container(
                margin: const EdgeInsets.all(4),
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: currentIndex == index ? Colors.blue : Colors.grey,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void avanzarCarrusel() {
    setState(() {
      currentIndex = (currentIndex + 1) % imagenes.length;
    });
  }

  void retrocederCarrusel() {
    setState(() {
      currentIndex = (currentIndex - 1 + imagenes.length) % imagenes.length;
    });
  }
}
