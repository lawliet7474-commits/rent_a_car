import 'package:flutter/material.dart';
import 'queries.dart';

class RentalRecordsScreen extends StatefulWidget {
  const RentalRecordsScreen({super.key});
  @override
  State<RentalRecordsScreen> createState() {
    return _RentalRecordsScreenState();
  }
}

class _RentalRecordsScreenState extends State<RentalRecordsScreen> {
  List<Map<String, dynamic>> records = [];

  @override
  void initState() {
    super.initState();
    loadRecords();
  }

  Future<void> loadRecords() async {
    records = await getRentalRecords();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rental Records'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: records.length,
        itemBuilder: (context, index) {
          final record = records[index];//one row from the JOIN query
          return ListTile(
            leading: const Icon(Icons.receipt_long),
            title: Text('${record['customerName']}'),
            subtitle: Text(
              'Rental ID: ${record['rentalId']}\n'
              'Car: ${record['brand']} ${record['model']} - ${record['plateNo']}\n'
              'Rental Date: ${record['rentalDate']}\n'
              'Expected Return: ${record['expectedReturnDate']}\n'
              'Status: ${record['rentalStatus']}',
            ),
          );
        },
      ),
    );
  }
}
