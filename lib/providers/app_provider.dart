// lib/providers/app_provider.dart
// Provider handles app state: auth, service data, search, filters

import 'package:flutter/foundation.dart';
import '../models/models.dart';

// ─── Auth Provider ─────────────────────────────────────────────────────────
class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  String _userName = '';
  String _userRole = '';

  bool get isLoggedIn => _isLoggedIn;
  String get userName => _userName;
  String get userRole => _userRole;

  /// Simulates login with dummy credentials
  Future<bool> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));

    if (email == 'admin@autoservice.com' && password == 'admin123') {
      _isLoggedIn = true;
      _userName = 'Admin User';
      _userRole = 'Manager';
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _isLoggedIn = false;
    _userName = '';
    _userRole = '';
    notifyListeners();
  }
}

// ─── Service Provider ──────────────────────────────────────────────────────
class ServiceProvider extends ChangeNotifier {
  List<ServiceRecord> _services = List.from(DummyData.services);
  List<ServiceRecord> _filtered = List.from(DummyData.services);
  String _searchQuery = '';
  ServiceStatus? _statusFilter;
  bool _isLoading = false;

  List<ServiceRecord> get services => _filtered;
  List<ServiceRecord> get allServices => _services;
  String get searchQuery => _searchQuery;
  ServiceStatus? get statusFilter => _statusFilter;
  bool get isLoading => _isLoading;

  // ─── Stats getters ───────────────────────────────────────────────
  int get totalCount => _services.length;
  int get activeCount => _services.where((s) => s.status == ServiceStatus.active).length;
  int get completedCount => _services.where((s) => s.status == ServiceStatus.completed).length;
  int get pendingCount => _services.where((s) => s.status == ServiceStatus.pending).length;
  double get totalRevenue => _services
      .where((s) => s.status == ServiceStatus.completed)
      .fold(0.0, (sum, s) => sum + s.amount);

  /// Returns 5 most recent services for dashboard
  List<ServiceRecord> get recentServices {
    final sorted = List<ServiceRecord>.from(_services)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted.take(5).toList();
  }

  void setSearch(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  void setStatusFilter(ServiceStatus? status) {
    _statusFilter = status;
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    _filtered = _services.where((s) {
      final car = DummyData.getCar(s.carId);
      final owner = DummyData.getOwner(s.ownerId);
      final matchesSearch = _searchQuery.isEmpty ||
          owner.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          car.regNumber.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          car.displayName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          DummyData.serviceTypeName(s.serviceType).toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesStatus = _statusFilter == null || s.status == _statusFilter;
      return matchesSearch && matchesStatus;
    }).toList();
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _statusFilter = null;
    _filtered = List.from(_services);
    notifyListeners();
  }
}

// ─── Settings / Cars & Owners Provider ───────────────────────────────────
class SettingsProvider extends ChangeNotifier {
  List<Owner> _owners = List.from(DummyData.owners);
  List<Car> _cars = List.from(DummyData.cars);

  List<Owner> get owners => _owners;
  List<Car> get cars => _cars;

  List<Car> carsForOwner(String ownerId) =>
      _cars.where((c) => c.ownerId == ownerId).toList();
}
