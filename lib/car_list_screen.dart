import 'package:flutter/material.dart';
import 'queries.dart';
import 'rental_screen.dart';

class CarListScreen extends StatefulWidget {
  const CarListScreen({super.key});
  @override
  State<CarListScreen> createState() {
    return _CarListScreenState();
  }
}

class _CarListScreenState extends State<CarListScreen> {
  List<Map<String, dynamic>> cars = [];

  @override
  void initState() {
    super.initState();
    loadCars();
  }

  Future<void> loadCars() async {
    cars = await getCars();
    setState(() {});
  }

  // check the status before going to the rental screen
  Future<void> checkStatus(Map<String, dynamic> car) async {
    if (car['status'] == 'Available') {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => RentalScreen(
            carId: car['carId'],
            carName: '${car['brand']} ${car['model']}',
          ),
        ),
      );
      // the status may have changed to Rented, so load again
      await loadCars();
    } else if (car['status'] == 'Rented') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This vehicle is already rented'),
        ),
      );
    } else if (car['status'] == 'Maintenance') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This vehicle is under maintenance and cannot be rented'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select a Car'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: cars.length,
        itemBuilder: (context, index) {
          final car = cars[index];//gets the current database row.
          return ListTile(
            leading: const Icon(Icons.directions_car),
            title: Text('${car['brand']} ${car['model']}'),
            subtitle: Text(
              'Plate No: ${car['plateNo']}\n'
              'Status: ${car['status']}\n'
              'Daily Rate: ${car['dailyRate']}',
            ),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () {
              checkStatus(car);
            },
          );
        },
      ),
    );
  }
}
