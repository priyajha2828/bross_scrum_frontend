import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../../../services/dio_client.dart';

class GoalProvider extends ChangeNotifier {
  // ============================================================
  // PRIVATE VARIABLES
  // ============================================================

  final List<String> _filters = [
    "All",
    "On Track",
    "At Risk",
    "Completed",
  ];

  String _selectedFilter = "All";

  String _searchQuery = "";

  List<Map<String, dynamic>> _goals = [];
  bool _isLoading = false;
  String? _errorMessage;
  String? _organizationId;

  // ============================================================
  // GETTERS
  // ============================================================

  List<String> get filters =>
      List.unmodifiable(_filters);

  String get selectedFilter => _selectedFilter;

  String get searchQuery => _searchQuery;

  Future<void> refreshGoals() async {
    await fetchGoals();
  }

  void setOrganizationId(String? id) => _organizationId = id;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchGoals() async {
    if (_organizationId == null) return;
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      final response = await DioClient.dio.get('/goals', queryParameters: {'organizationId': _organizationId});
      final data = response.data['data'] as List<dynamic>? ?? [];
      _goals = data.map((e) {
        final g = e as Map<String, dynamic>;
        return {
          'title': g['title'],
          'description': g['description'] ?? '',
          'category': 'General',
          'status': g['status'] ?? 'ACTIVE',
          'progress': 0.0,
          'dueDate': '',
          'owner': '',
          'icon': Icons.flag_outlined,
          'id': g['id'],
        };
      }).toList();
    } on DioException catch (e) {
      _errorMessage = e.response?.data?['message'] ?? 'Failed to load goals';
      _goals = [];
    } catch (e) {
      _errorMessage = e.toString();
      _goals = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  List<Map<String, dynamic>> get goals =>
      List.unmodifiable(_goals);

  // ============================================================
  // FILTERED GOALS
  // ============================================================

  List<Map<String, dynamic>> get filteredGoals {
    List<Map<String, dynamic>> result =
    List<Map<String, dynamic>>.from(_goals);

    // Filter
    if (_selectedFilter != "All") {
      result = result.where((goal) {
        return goal["status"] == _selectedFilter;
      }).toList();
    }

    // Search
    if (_searchQuery.trim().isNotEmpty) {
      final query =
      _searchQuery.trim().toLowerCase();

      result = result.where((goal) {
        final title =
        goal["title"].toString().toLowerCase();

        final description =
        goal["description"]
            .toString()
            .toLowerCase();

        final category =
        goal["category"]
            .toString()
            .toLowerCase();

        return title.contains(query) ||
            description.contains(query) ||
            category.contains(query);
      }).toList();
    }

    return result;
  }

  // ============================================================
  // CHANGE FILTER
  // ============================================================

  void changeFilter(String filter) {
    if (!_filters.contains(filter)) {
      return;
    }

    _selectedFilter = filter;

    notifyListeners();
  }

  // ============================================================
  // SEARCH
  // ============================================================

  void searchGoals(String query) {
    _searchQuery = query;

    notifyListeners();
  }

  // ============================================================
  // ADD GOAL
  // ============================================================

  void addGoal({
    required String title,
    required String description,
    required String category,
    required String dueDate,
  }) {
    _goals.add({
      "title": title,
      "description": description,
      "category": category,
      "status": "On Track",
      "progress": 0.0,
      "dueDate": dueDate,
      "owner": "You",
      "icon": Icons.flag_outlined,
    });

    notifyListeners();
  }

  // ============================================================
  // DELETE GOAL
  // ============================================================

  void deleteGoal(int index) {
    if (index < 0 || index >= _goals.length) {
      return;
    }

    _goals.removeAt(index);

    notifyListeners();
  }

  // ============================================================
  // UPDATE STATUS
  // ============================================================

  void updateGoalStatus(
      int index,
      String status,
      ) {
    if (index < 0 || index >= _goals.length) {
      return;
    }

    _goals[index]["status"] = status;

    notifyListeners();
  }

  // ============================================================
  // UPDATE PROGRESS
  // ============================================================

  void updateProgress(
      int index,
      double progress,
      ) {
    if (index < 0 || index >= _goals.length) {
      return;
    }

    _goals[index]["progress"] =
        progress.clamp(0.0, 1.0);

    if (progress >= 1.0) {
      _goals[index]["status"] = "Completed";
    }

    notifyListeners();
  }

  // ============================================================
  // SORT GOALS
  // ============================================================

  void sortGoals(String type) {
    switch (type) {
      case "title":
        _goals.sort(
              (a, b) => a["title"]
              .toString()
              .toLowerCase()
              .compareTo(
            b["title"]
                .toString()
                .toLowerCase(),
          ),
        );
        break;

      case "progress":
        _goals.sort(
              (a, b) =>
              (b["progress"] as double)
                  .compareTo(
                a["progress"] as double,
              ),
        );
        break;

      case "status":
        _goals.sort(
              (a, b) => a["status"]
              .toString()
              .compareTo(
            b["status"].toString(),
          ),
        );
        break;
    }

    notifyListeners();
  }

  // ============================================================
  // CLEAR SEARCH
  // ============================================================

  void clearSearch() {
    _searchQuery = "";

    notifyListeners();
  }

  // ============================================================
  // RESET FILTER
  // ============================================================

  void resetFilter() {
    _selectedFilter = "All";

    notifyListeners();
  }
}