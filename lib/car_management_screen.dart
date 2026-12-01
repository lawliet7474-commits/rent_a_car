import 'package:flutter/material.dart';
import 'queries.dart';

class CarManagementScreen extends StatefulWidget {
  const CarManagementScreen({super.key});
  @override
  State<CarManagementScreen> createState() {
    return _CarManagementScreenState();
  }
}

class _CarManagementScreenState extends State<CarManagementScreen> {
  final formKey = GlobalKey<FormState>();
  final brandController = TextEditingController();
  final modelController = TextEditingController();
  final yearController = TextEditingController();
  final plateController = TextEditingController();
  final colorController = TextEditingController();
  final rateController = TextEditingController();
  String status = 'Available';
  List<Map<String, dynamic>> cars = [];

  @override
  void initState() {
    super.initState();
    loadCars();
  }

  @override
  void dispose() {
    brandController.dispose();
    modelController.dispose();
    yearController.dispose();
    plateController.dispose();
    colorController.dispose();
    rateController.dispose();
    super.dispose();
  }

  Future<void> loadCars() async {
    cars = await getCars();
    setState(() {});
  }

  Future<void> saveCar() async {
    if (!formKey.currentState!.validate()) return;
    await addCar(
      brandController.text.trim(),
      modelController.text.trim(),
      int.parse(yearController.text.trim()),
      plateController.text.trim(),
      colorController.text.trim(),
      double.parse(rateController.text.trim()),
      status,
    );
    brandController.clear();
    modelController.clear();
    yearController.clear();
    plateController.clear();
    colorController.clear();
    rateController.clear();
    status = 'Available';
    await loadCars();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Car added'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Car Management'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Form(
            key: formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: brandController,
                  decoration: const InputDecoration(
                    labelText: 'Brand',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Brand is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: modelController,
                  decoration: const InputDecoration(
                    labelText: 'Model',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Model is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: yearController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Manufacturing Year',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Year is required';
                    }
                    if (int.tryParse(value.trim()) == null) {
                      return 'Enter a valid year';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: plateController,
                  decoration: const InputDecoration(
                    labelText: 'Plate Number',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Plate number is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: colorController,
                  decoration: const InputDecoration(
                    labelText: 'Color',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Color is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: rateController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Daily Rate',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Daily rate is required';
                    }
                    if (double.tryParse(value.trim()) == null) {
                      return 'Enter a valid number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Text('Status: '),
                    const SizedBox(width: 12),
                    DropdownButton<String>(
                      value: status,
                      items: const [
                        DropdownMenuItem(
                          value: 'Available',
                          child: Text('Available'),
                        ),
                        DropdownMenuItem(
                          value: 'Rented',
                          child: Text('Rented'),
                        ),
                        DropdownMenuItem(
                          value: 'Maintenance',
                          child: Text('Maintenance'),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          status = value!;
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: saveCar,
                    child: const Text('Add Car'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Company Vehicles',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          for (final car in cars)
            ListTile(
              leading: const Icon(Icons.directions_car),
              title: Text('${car['brand']} ${car['model']} (${car['year']})'),
              subtitle: Text(
                'Plate No: ${car['plateNo']}\n'
                'Color: ${car['color']}\n'
                'Status: ${car['status']}\n'
                'Daily Rate: ${car['dailyRate']}',
              ),
            ),
        ],
      ),
    );
  }
}
