import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../../../services/dio_client.dart';
import '../../../config/api_constant.dart';

class InboxProvider extends ChangeNotifier {
  InboxProvider() {
    fetchNotifications();
  }
  final List<String> _tabs = [
    "Direct",
    "Following",
    "All",
  ];

  String _selectedTab = "Direct";
  String _searchQuery = "";

  List<Map<String, dynamic>> _messages = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<String> get tabs => List.unmodifiable(_tabs);
  String get selectedTab => _selectedTab;
  String get searchQuery => _searchQuery;
  List<Map<String, dynamic>> get messages => List.unmodifiable(_messages);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  List<Map<String, dynamic>> get filteredMessages {
    List<Map<String, dynamic>> result =
        List<Map<String, dynamic>>.from(_messages);

    if (_selectedTab != "All") {
      result = result.where((message) {
        return message["category"] == _selectedTab;
      }).toList();
    }

    if (_searchQuery.trim().isNotEmpty) {
      final query = _searchQuery.trim().toLowerCase();
      result = result.where((message) {
        final title = message["title"].toString().toLowerCase();
        final subtitle = message["subtitle"].toString().toLowerCase();
        final description = message["description"].toString().toLowerCase();
        return title.contains(query) ||
            subtitle.contains(query) ||
            description.contains(query);
      }).toList();
    }

    return result;
  }

  void changeTab(String tab) {
    _selectedTab = tab;
    notifyListeners();
  }

  void search(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Future<void> refreshInbox() => fetchNotifications();

  void markAsRead(int index) {
    if (index < 0 || index >= _messages.length) return;
    _messages[index]['unread'] = false;
    notifyListeners();
  }

  Future<void> fetchNotifications() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      final response = await DioClient.dio.get("/notifications");
      final data = response.data["data"] as List<dynamic>? ?? [];
      _messages = data.map((e) {
        final n = e as Map<String, dynamic>;
        return {
          "title": n["title"] ?? "",
          "subtitle": n["body"] ?? "",
          "description": n["body"] ?? "",
          "icon": Icons.notifications_none_outlined,
          "iconType": n["type"] ?? "system",
          "category": "All",
          "unread": !(n["isRead"] ?? false),
          "id": n["id"],
        };
      }).toList();
    } on DioException catch (e) {
      _errorMessage = e.response?.data?["message"] ?? "Failed to load notifications";
      _messages = [];
    } catch (e) {
      _errorMessage = e.toString();
      _messages = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}