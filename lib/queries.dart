import 'dbHelper.dart';

// ---------- Car ----------

Future<void> addCar(
  String brand,
  String model,
  int year,
  String plateNo,
  String color,
  double dailyRate,
  String status,
) async {
  await database.insert(
    'Car',
    {
      'brand': brand,
      'model': model,
      'year': year,
      'plateNo': plateNo,
      'color': color,
      'dailyRate': dailyRate,
      'status': status,
    },
  );
}

Future<List<Map<String, dynamic>>> getCars() async {
  return database.query(
    'Car',
    orderBy: 'carId DESC',
  );
}

Future<void> updateCarStatus(int carId, String status) async {
  await database.update(
    'Car',
    {
      'status': status,
    },
    where: 'carId = ?',
    whereArgs: [carId],
  );
}

// ---------- Customer ----------

// insert() gives back the id of the new row, we need it for the Rental table
Future<int> addCustomer(
  String customerName,
  String customerPhone,
  String customerLicense,
) async {
  return database.insert(
    'Customer',
    {
      'customerName': customerName,
      'customerPhone': customerPhone,
      'customerLicense': customerLicense,
    },
  );
}

// ---------- Rental ----------

Future<void> addRental(
  int carId,
  int customerId,
  String rentalDate,
  String expectedReturnDate,
) async {
  await database.insert(
    'Rental',
    {
      'carId': carId,
      'customerId': customerId,
      'rentalDate': rentalDate,
      'expectedReturnDate': expectedReturnDate,
      'status': 'Active',
    },
  );
}

// JOIN the three tables so every record shows customer and car info
Future<List<Map<String, dynamic>>> getRentalRecords() async {
  return database.rawQuery('''
    SELECT Rental.rentalId,
           Customer.customerName,
           Car.brand,
           Car.model,
           Car.plateNo,
           Rental.rentalDate,
           Rental.expectedReturnDate,
           Rental.status AS rentalStatus
    FROM Rental
    JOIN Customer ON Rental.customerId = Customer.customerId
    JOIN Car ON Rental.carId = Car.carId
    ORDER BY Rental.rentalId DESC
  ''');
}
