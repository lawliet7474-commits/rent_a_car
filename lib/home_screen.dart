import 'package:flutter/material.dart';
import 'car_management_screen.dart';
import 'car_list_screen.dart';
import 'rental_records_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rent-A-Car'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.directions_car,
              size: 90,
              color: Colors.blue,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CarManagementScreen(),
                  ),
                );
              },
              child: const Text('Car Management'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CarListScreen(),
                  ),
                );
              },
              child: const Text('Rent a Car'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const RentalRecordsScreen(),
                  ),
                );
              },
              child: const Text('Rental Records'),
            ),
          ],
        ),
      ),
    );
  }
}
