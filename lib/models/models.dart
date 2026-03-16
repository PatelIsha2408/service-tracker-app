// lib/models/models.dart
// Dummy data models for Service Center Management System

/// Represents the status of a service
enum ServiceStatus { active, completed, pending, cancelled }

/// Represents the type of service performed
enum ServiceType { oilChange, tyrePuncture, fullService, engineRepair, bodyWork, brakeService, acService, electrical }

// ─── Owner Model ─────────────────────────────────────────────────────────────
class Owner {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String address;
  final DateTime createdAt;

  const Owner({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.address,
    required this.createdAt,
  });
}

// ─── Car Model ───────────────────────────────────────────────────────────────
class Car {
  final String id;
  final String ownerId;
  final String make;       // e.g., Maruti, Hyundai
  final String model;      // e.g., Swift, i20
  final String year;
  final String regNumber;  // Registration number
  final String color;
  final String fuelType;   // Petrol / Diesel / CNG / Electric

  const Car({
    required this.id,
    required this.ownerId,
    required this.make,
    required this.model,
    required this.year,
    required this.regNumber,
    required this.color,
    required this.fuelType,
  });

  String get displayName => '$make $model ($year)';
}

// ─── Service Model ────────────────────────────────────────────────────────────
class ServiceRecord {
  final String id;
  final String carId;
  final String ownerId;
  final ServiceType serviceType;
  final ServiceStatus status;
  final String description;
  final double amount;
  final DateTime createdAt;
  final DateTime? completedAt;
  final String mechanicName;
  final List<String> partsReplaced;
  final String? notes;

  const ServiceRecord({
    required this.id,
    required this.carId,
    required this.ownerId,
    required this.serviceType,
    required this.status,
    required this.description,
    required this.amount,
    required this.createdAt,
    this.completedAt,
    required this.mechanicName,
    this.partsReplaced = const [],
    this.notes,
  });
}

// ─── Dummy Data ───────────────────────────────────────────────────────────────
class DummyData {
  // Owners
  static final List<Owner> owners = [
    Owner(id: 'o1', name: 'Rajesh Kumar', phone: '9876543210', email: 'rajesh@gmail.com', address: '12, MG Road, Bangalore', createdAt: DateTime(2024, 1, 10)),
    Owner(id: 'o2', name: 'Priya Sharma', phone: '9812345678', email: 'priya@gmail.com', address: '45, Nehru Nagar, Delhi', createdAt: DateTime(2024, 2, 5)),
    Owner(id: 'o3', name: 'Arun Mehta', phone: '9988776655', email: 'arun@gmail.com', address: '78, FC Road, Pune', createdAt: DateTime(2024, 3, 15)),
    Owner(id: 'o4', name: 'Sunita Reddy', phone: '9765432109', email: 'sunita@gmail.com', address: '23, Anna Nagar, Chennai', createdAt: DateTime(2024, 4, 20)),
    Owner(id: 'o5', name: 'Vikram Singh', phone: '9654321098', email: 'vikram@gmail.com', address: '56, Civil Lines, Jaipur', createdAt: DateTime(2024, 5, 1)),
  ];

  // Cars
  static final List<Car> cars = [
    Car(id: 'c1', ownerId: 'o1', make: 'Maruti', model: 'Swift', year: '2022', regNumber: 'KA 01 AB 1234', color: 'Red', fuelType: 'Petrol'),
    Car(id: 'c2', ownerId: 'o2', make: 'Hyundai', model: 'i20', year: '2021', regNumber: 'DL 09 CD 5678', color: 'White', fuelType: 'Diesel'),
    Car(id: 'c3', ownerId: 'o3', make: 'Tata', model: 'Nexon', year: '2023', regNumber: 'MH 12 EF 9012', color: 'Blue', fuelType: 'Electric'),
    Car(id: 'c4', ownerId: 'o4', make: 'Honda', model: 'City', year: '2020', regNumber: 'TN 07 GH 3456', color: 'Silver', fuelType: 'Petrol'),
    Car(id: 'c5', ownerId: 'o5', make: 'Toyota', model: 'Fortuner', year: '2022', regNumber: 'RJ 14 IJ 7890', color: 'Black', fuelType: 'Diesel'),
    Car(id: 'c6', ownerId: 'o1', make: 'Maruti', model: 'Baleno', year: '2023', regNumber: 'KA 02 KL 2345', color: 'Gray', fuelType: 'CNG'),
  ];

  // Services
  static final List<ServiceRecord> services = [
    ServiceRecord(
      id: 's1', carId: 'c1', ownerId: 'o1',
      serviceType: ServiceType.fullService,
      status: ServiceStatus.active,
      description: 'Full car service including oil change, filter replacement, and general inspection',
      amount: 4500.0,
      createdAt: DateTime(2025, 2, 25),
      mechanicName: 'Ramesh B.',
      partsReplaced: ['Oil Filter', 'Air Filter', 'Engine Oil 5L'],
      notes: 'Customer requested AC check as well',
    ),
    ServiceRecord(
      id: 's2', carId: 'c2', ownerId: 'o2',
      serviceType: ServiceType.brakeService,
      status: ServiceStatus.completed,
      description: 'Front and rear brake pad replacement',
      amount: 3200.0,
      createdAt: DateTime(2025, 2, 20),
      completedAt: DateTime(2025, 2, 21),
      mechanicName: 'Suresh K.',
      partsReplaced: ['Front Brake Pads', 'Rear Brake Pads'],
    ),
    ServiceRecord(
      id: 's3', carId: 'c3', ownerId: 'o3',
      serviceType: ServiceType.electrical,
      status: ServiceStatus.completed,
      description: 'Battery health check and software update for EV',
      amount: 2800.0,
      createdAt: DateTime(2025, 2, 18),
      completedAt: DateTime(2025, 2, 19),
      mechanicName: 'Ankit P.',
      partsReplaced: [],
      notes: 'Software updated to v4.2.1',
    ),
    ServiceRecord(
      id: 's4', carId: 'c4', ownerId: 'o4',
      serviceType: ServiceType.acService,
      status: ServiceStatus.active,
      description: 'AC gas refill and condenser cleaning',
      amount: 1800.0,
      createdAt: DateTime(2025, 2, 26),
      mechanicName: 'Manoj T.',
      partsReplaced: ['AC Gas R134a'],
    ),
    ServiceRecord(
      id: 's5', carId: 'c5', ownerId: 'o5',
      serviceType: ServiceType.engineRepair,
      status: ServiceStatus.completed,
      description: 'Engine overhaul and timing belt replacement',
      amount: 18500.0,
      createdAt: DateTime(2025, 2, 10),
      completedAt: DateTime(2025, 2, 15),
      mechanicName: 'Ramesh B.',
      partsReplaced: ['Timing Belt', 'Water Pump', 'Valve Gasket'],
    ),
    ServiceRecord(
      id: 's6', carId: 'c6', ownerId: 'o1',
      serviceType: ServiceType.tyrePuncture,
      status: ServiceStatus.completed,
      description: 'Two tyre puncture repair and balancing',
      amount: 600.0,
      createdAt: DateTime(2025, 2, 22),
      completedAt: DateTime(2025, 2, 22),
      mechanicName: 'Suresh K.',
      partsReplaced: [],
    ),
    ServiceRecord(
      id: 's7', carId: 'c1', ownerId: 'o1',
      serviceType: ServiceType.oilChange,
      status: ServiceStatus.pending,
      description: 'Engine oil change and oil filter replacement',
      amount: 1200.0,
      createdAt: DateTime(2025, 2, 27),
      mechanicName: 'Ankit P.',
      partsReplaced: ['Engine Oil 4L', 'Oil Filter'],
    ),
  ];

  // ─── Helper Methods ───────────────────────────────────────────────
  static Owner getOwner(String id) => owners.firstWhere((o) => o.id == id);
  static Car getCar(String id) => cars.firstWhere((c) => c.id == id);
  
  static double get totalRevenue =>
      services.where((s) => s.status == ServiceStatus.completed).fold(0.0, (sum, s) => sum + s.amount);
  
  static int get activeCount => services.where((s) => s.status == ServiceStatus.active).length;
  static int get completedCount => services.where((s) => s.status == ServiceStatus.completed).length;

  // Service type display names
  static String serviceTypeName(ServiceType type) {
    switch (type) {
      case ServiceType.oilChange: return 'Oil Change';
      case ServiceType.tyrePuncture: return 'Tyre Puncture';
      case ServiceType.fullService: return 'Full Service';
      case ServiceType.engineRepair: return 'Engine Repair';
      case ServiceType.bodyWork: return 'Body Work';
      case ServiceType.brakeService: return 'Brake Service';
      case ServiceType.acService: return 'AC Service';
      case ServiceType.electrical: return 'Electrical';
    }
  }
}
