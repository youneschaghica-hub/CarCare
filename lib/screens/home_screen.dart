import 'package:flutter/material.dart';
import 'vehicles_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CarCare'),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const Text(
              'Bienvenue sur CarCare',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text('Votre tableau de bord automobile'),
            const SizedBox(height: 25),
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.directions_car,
                  color: Colors.blue,
                  size: 35,
                ),
                title: const Text('Mes véhicules'),
                subtitle: const Text('Gérer mes véhicules'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const VehiclesScreen(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}