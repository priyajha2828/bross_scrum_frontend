import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../../../services/dio_client.dart';

import '../../../routes/app_route.dart';

class AdminHomeProvider extends ChangeNotifier {
  AdminHomeProvider() { fetchHome(); }

  // ============================================================
  // YOUR APPS
  // ============================================================

  List<Map<String, dynamic>> apps = [];

  // ============================================================
  // FREQUENTLY VISITED
  // ============================================================

  List<Map<String, dynamic>> frequentlyVisited = [];

  // ============================================================
  // RECENT ACTIVITY
  // ============================================================

  List<Map<String, dynamic>> activities = [];

  Future<void> refreshHome() async {
    await Future.delayed(
      const Duration(seconds: 1),
    );

    notifyListeners();
  }

  Future<void> fetchHome() async {
    try {
      final response = await DioClient.dio.get('/home');
      final data = response.data['data'] as Map<String, dynamic>? ?? {};
      apps = (data['apps'] as List<dynamic>? ?? []).cast<Map<String, dynamic>>();
      frequentlyVisited = (data['frequentlyVisited'] as List<dynamic>? ?? []).cast<Map<String, dynamic>>();
      activities = (data['activities'] as List<dynamic>? ?? []).cast<Map<String, dynamic>>();
      notifyListeners();
    } catch (_) {}
  }
}