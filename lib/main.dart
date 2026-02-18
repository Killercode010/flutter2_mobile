import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter layout demo',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Producto'),
          leading: const Icon(Icons.arrow_back), // Icono de regreso
          actions: const [
            Padding(
              padding: EdgeInsets.only(right: 16.0),
              child: Icon(Icons.star_border), // Icono de favorito
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Imagen principal
              Center(
                child: Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: const DecorationImage(
                      image: NetworkImage(
                  'https://lh3.googleusercontent.com/gps-cs-s/AHVAweqveGX9Dg2Kr00sT9Hee1exnYL_H0WfKsxPaRrNmsjz6F8ZCccnZ08LT2K1X6eJ1cVWXE1GdB1TXV7DB1_xs6gJDwi-gDvsWFzOFbsSGwMahY3ZtAM4FeT9ezz9Rt5iW26t8tYSakSjJnk=w408-h270-k-no',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              
              // Titulo y calificacion 
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Lago de Como",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: const [
                      Icon(Icons.star, color: Colors.red, size: 24.0),
                      SizedBox(width: 4),
                      Text(
                        "4.8",
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              // 3 iconos (clase)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildIconWithText(Icons.directions, "directions"),
                  _buildIconWithText(Icons.phone, "call"),
                  _buildIconWithText(Icons.share, "share"),
                ],
              ),
              const SizedBox(height: 20),
              
              // Seccion de descripcion
              const Text(
                'Description',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Lago emblemático conocido por su belleza panorámica, vista a las montañas y antiguas residencias lacustres. Lago famoso por haber salido en la pelicula de Star Wars para presentar al protagonista Anakin Skywalker con su futura esposa Padme.',
                style: TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 20),
              
              // Seccion de seleccion de color
              const Text(
                'Color:',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 10),
              
              // Indicadores circulares de color
              Row(
                children: [
                  _buildColorIndicator(Colors.red),
                  const SizedBox(width: 12),
                  _buildColorIndicator(Colors.blue),
                  const SizedBox(width: 12),
                  _buildColorIndicator(Colors.green),
                  const SizedBox(width: 12),
                  _buildColorIndicator(Colors.purple),
                ],
              ),
              const SizedBox(height: 30),
              
              // Botones inferiores
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Boton principal "Add to Cart"
                  Expanded(
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: const Center(
                        child: Text(
                          'Add to Cart',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  
                  // Boton secundario con icono de corazón
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const Icon(
                      Icons.favorite_border,
                      color: Colors.blue,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget para crear los iconos con texto
  Widget _buildIconWithText(IconData icon, String text) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.blue, size: 30.0),
        const SizedBox(height: 4),
        Text(
          text,
          style: const TextStyle(color: Colors.blue, fontSize: 12),
        ),
      ],
    );
  }

  // Widget auxiliar para crear los indicadores de color
  Widget _buildColorIndicator(Color color) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.shade300, width: 2),
      ),
    );
  }
}