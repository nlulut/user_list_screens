import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/api_service.dart';

class UserProvider extends ChangeNotifier {
  final ApiService _apiService;

  UserProvider({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  // State
  List<User> _users = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';

  // Flag caching sederhana (Latihan 5)
  bool _isDataLoaded = false;

  // Getter dengan filter pencarian (Latihan 2)
  List<User> get users {
    if (_searchQuery.isEmpty) {
      return _users;
    }
    final query = _searchQuery.toLowerCase();
    return _users.where((user) {
      return user.name.toLowerCase().contains(query) ||
          user.email.toLowerCase().contains(query);
    }).toList();
  }

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasError => _errorMessage != null;
  bool get isEmpty => users.isEmpty && !_isLoading && !hasError;
  String get searchQuery => _searchQuery;
  bool get isDataLoaded => _isDataLoaded;

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  /// Memuat daftar user dengan mekanisme caching sederhana.
  /// Hanya melakukan request ke API jika data belum dimuat atau [forceRefresh] bernilai true.
  Future<void> fetchUsers({bool forceRefresh = false}) async {
    if (_isDataLoaded && !forceRefresh) {
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _users = await _apiService.getUsers();
      _errorMessage = null;
      _isDataLoaded = true;
    } catch (e) {
      _errorMessage = e.toString();
      _users = [];
      _isDataLoaded = false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Memaksa pembaruan data dari server (bypass cache).
  Future<void> refresh() async {
    await fetchUsers(forceRefresh: true);
  }

  @override
  void dispose() {
    _apiService.dispose();
    super.dispose();
  }
}