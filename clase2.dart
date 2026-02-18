import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Flutter layout demo';
    return MaterialApp(
      title: appTitle,
      home: Scaffold(
        appBar: AppBar(title: const Text(appTitle)),
        body: const Center(
          child: Column(
            children: [
              Image(
                image: NetworkImage(
                  'https://lh3.googleusercontent.com/gps-cs-s/AHVAweqveGX9Dg2Kr00sT9Hee1exnYL_H0WfKsxPaRrNmsjz6F8ZCccnZ08LT2K1X6eJ1cVWXE1GdB1TXV7DB1_xs6gJDwi-gDvsWFzOFbsSGwMahY3ZtAM4FeT9ezz9Rt5iW26t8tYSakSjJnk=w408-h270-k-no',
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Lago de Como",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.star, color: Colors.red, size: 30.0),
                  SizedBox(width: 4),
                  Text("4.8"),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Primer icono con texto
                  Column(
                    children: [
                      Icon(Icons.directions, color: Colors.blue, size: 24.0),
                      Text(
                        "directions",
                        style: TextStyle(color: Colors.blue),
                      ),
                    ],
                  ),
                  SizedBox(width: 15),
                  // Segundo icono con texto
                  Column(
                    children: [
                      Icon(Icons.phone, color: Colors.blue, size: 30.0),
                      Text(
                        "call",
                        style: TextStyle(color: Colors.blue),
                      ),
                    ],
                  ),
                  SizedBox(width: 15),
                  // Tercer icono con texto
                  Column(
                    children: [
                      Icon(Icons.share, color: Colors.blue, size: 30.0),
                      Text(
                        "share",
                        style: TextStyle(color: Colors.blue),
                      ),
                    ],
                  ),
                ],
              ),
              Text(
                "Lago emblemático conocido por su belleza panorámica, vista a las montañas y antiguas residencias lacustres. Lago famoso por haber salido en la pelicula de Star Wars para presnetar al protagonista Anakin Skywalker con su futura esposa Padme. Suele visitrase este lugar en verano pese a su clima para garantizar a sus turistas un ecxelente clima",
              ),
            ],
          ),
        ),
      ),
    );
  }
}