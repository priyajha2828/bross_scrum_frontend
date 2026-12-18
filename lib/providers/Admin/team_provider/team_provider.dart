import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../../../services/dio_client.dart';

class TeamProvider extends ChangeNotifier {
  // ============================================================
  // PRIVATE VARIABLES
  // ============================================================

  final List<String> _filters = [
    "All",
    "Active",
    "Inactive",
  ];

  String _selectedFilter = "All";

  String _searchQuery = "";

  List<Map<String, dynamic>> _teams = [];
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

  Future<void> refreshTeams() async {
    await fetchTeams();
  }

  void setOrganizationId(String? id) => _organizationId = id;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchTeams() async {
    if (_organizationId == null) return;
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      final response = await DioClient.dio.get('/teams', queryParameters: {'organizationId': _organizationId});
      final data = response.data['data'] as List<dynamic>? ?? [];
      _teams = data.map((e) {
        final t = e as Map<String, dynamic>;
        return {
          'name': t['name'],
          'description': t['description'] ?? '',
          'status': 'Active',
          'members': 0,
          'projects': 0,
          'lead': '',
          'icon': Icons.groups_outlined,
          'id': t['id'],
        };
      }).toList();
    } on DioException catch (e) {
      _errorMessage = e.response?.data?['message'] ?? 'Failed to load teams';
      _teams = [];
    } catch (e) {
      _errorMessage = e.toString();
      _teams = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  List<Map<String, dynamic>> get teams =>
      List.unmodifiable(_teams);

  // ============================================================
  // FILTERED TEAMS
  // ============================================================

  List<Map<String, dynamic>> get filteredTeams {
    List<Map<String, dynamic>> result =
    List<Map<String, dynamic>>.from(_teams);

    // Status filter
    if (_selectedFilter != "All") {
      result = result.where((team) {
        return team["status"] == _selectedFilter;
      }).toList();
    }

    // Search
    if (_searchQuery.trim().isNotEmpty) {
      final query =
      _searchQuery.trim().toLowerCase();

      result = result.where((team) {
        final name =
        team["name"].toString().toLowerCase();

        final description =
        team["description"]
            .toString()
            .toLowerCase();

        final lead =
        team["lead"].toString().toLowerCase();

        return name.contains(query) ||
            description.contains(query) ||
            lead.contains(query);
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

  void searchTeams(String query) {
    _searchQuery = query;

    notifyListeners();
  }

  // ============================================================
  // ADD TEAM
  // ============================================================

  void addTeam({
    required String name,
    required String description,
    required String lead,
  }) {
    _teams.add({
      "name": name,
      "description": description,
      "status": "Active",
      "members": 0,
      "projects": 0,
      "lead": lead.isEmpty ? "Not assigned" : lead,
      "icon": Icons.groups_outlined,
    });

    notifyListeners();
  }

  // ============================================================
  // DELETE TEAM
  // ============================================================

  void deleteTeam(int index) {
    if (index < 0 || index >= _teams.length) {
      return;
    }

    _teams.removeAt(index);

    notifyListeners();
  }

  // ============================================================
  // UPDATE STATUS
  // ============================================================

  void updateTeamStatus(
      int index,
      String status,
      ) {
    if (index < 0 || index >= _teams.length) {
      return;
    }

    _teams[index]["status"] = status;

    notifyListeners();
  }

  // ============================================================
  // SORT
  // ============================================================

  void sortTeams(String type) {
    switch (type) {
      case "name":
        _teams.sort(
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

      case "members":
        _teams.sort(
              (a, b) =>
              (b["members"] as int)
                  .compareTo(
                a["members"] as int,
              ),
        );
        break;

      case "projects":
        _teams.sort(
              (a, b) =>
              (b["projects"] as int)
                  .compareTo(
                a["projects"] as int,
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