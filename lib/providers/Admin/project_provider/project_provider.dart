import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../../../services/dio_client.dart';

class ProjectProvider extends ChangeNotifier {
  // ============================================================
  // PRIVATE VARIABLES
  // ============================================================

  final List<String> _filters = [
    "All",
    "Active",
    "Completed",
    "Archived",
  ];

  String _selectedFilter = "All";

  String _searchQuery = "";

  List<Map<String, dynamic>> _projects = [];
  bool _isLoading = false;
  String? _errorMessage;
  String? _organizationId;

  // ============================================================
  // GETTERS
  // ============================================================

  List<String> get filters => List.unmodifiable(_filters);

  String get selectedFilter => _selectedFilter;

  String get searchQuery => _searchQuery;

  List<Map<String, dynamic>> get projects =>
      List.unmodifiable(_projects);

  // ============================================================
  // FILTERED PROJECTS GETTER
  // ============================================================

  List<Map<String, dynamic>> get filteredProjects {
    List<Map<String, dynamic>> result =
    List<Map<String, dynamic>>.from(_projects);

    // Filter by status
    if (_selectedFilter != "All") {
      result = result.where((project) {
        return project["status"] == _selectedFilter;
      }).toList();
    }

    // Search
    if (_searchQuery.trim().isNotEmpty) {
      final query = _searchQuery
          .trim()
          .toLowerCase();

      result = result.where((project) {
        final name = project["name"]
            .toString()
            .toLowerCase();

        final description = project["description"]
            .toString()
            .toLowerCase();

        return name.contains(query) ||
            description.contains(query);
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

  void searchProjects(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Future<void> refreshProjects() async {
    await fetchProjects();
  }

  void setOrganizationId(String? id) {
    _organizationId = id;
  }

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchProjects() async {
    if (_organizationId == null) return;
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      final response = await DioClient.dio.get(
        '/projects',
        queryParameters: {'organizationId': _organizationId},
      );
      final data = response.data['data'] as List<dynamic>? ?? [];
      _projects = data.map((e) {
        final p = e as Map<String, dynamic>;
        return {
          'name': p['name'],
          'description': p['description'] ?? '',
          'status': p['status'] ?? 'Active',
          'progress': 0.0,
          'members': 0,
          'tasks': 0,
          'dueDate': '',
          'icon': Icons.folder_outlined,
          'id': p['id'],
        };
      }).toList();
    } on DioException catch (e) {
      _errorMessage = e.response?.data?['message'] ?? 'Failed to load projects';
      _projects = [];
    } catch (e) {
      _errorMessage = e.toString();
      _projects = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ============================================================
  // ADD PROJECT
  // ============================================================

  void addProject({
    required String name,
    required String description,
  }) {
    _projects.add({
      "name": name,
      "description": description,
      "status": "Active",
      "progress": 0.0,
      "members": 1,
      "tasks": 0,
      "dueDate": "Not set",
      "icon": Icons.folder_outlined,
    });

    notifyListeners();
  }

  // ============================================================
  // DELETE PROJECT
  // ============================================================

  void deleteProject(int index) {
    if (index < 0 || index >= _projects.length) {
      return;
    }

    _projects.removeAt(index);

    notifyListeners();
  }

  // ============================================================
  // UPDATE PROJECT STATUS
  // ============================================================

  void updateProjectStatus(
      int index,
      String status,
      ) {
    if (index < 0 || index >= _projects.length) {
      return;
    }

    _projects[index]["status"] = status;

    notifyListeners();
  }

  // ============================================================
  // UPDATE PROGRESS
  // ============================================================

  void updateProgress(
      int index,
      double progress,
      ) {
    if (index < 0 || index >= _projects.length) {
      return;
    }

    _projects[index]["progress"] =
        progress.clamp(0.0, 1.0);

    notifyListeners();
  }

  // ============================================================
  // SORT PROJECTS
  // ============================================================

  void sortProjects(String type) {
    switch (type) {
      case "name":
        _projects.sort(
              (a, b) => a["name"]
              .toString()
              .toLowerCase()
              .compareTo(
            b["name"]
                .toString()
                .toLowerCase(),
          ),
        );
        break;

      case "progress":
        _projects.sort(
              (a, b) =>
              (b["progress"] as double)
                  .compareTo(
                a["progress"] as double,
              ),
        );
        break;

      case "status":
        _projects.sort(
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