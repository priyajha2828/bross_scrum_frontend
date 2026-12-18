import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../../../../resources/color/custom_color.dart';
import '../../../../routes/app_route.dart';
import '../../../../services/dio_client.dart';

class SpaceModel {
  final String name;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  bool isStarred;
  final void Function(BuildContext context)? onTap;

  SpaceModel({
    required this.name,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    this.isStarred = false,
    this.onTap,
  });
}

class SpacesProvider extends ChangeNotifier {
  SpacesProvider() { fetchSpaces(); }
  final List<SpaceModel> _spaces = [];

  String _searchQuery = '';

  List<SpaceModel> get allSpaces => _spaces;

  List<SpaceModel> get starredSpaces =>
      _spaces.where((s) => s.isStarred).toList();

  List<SpaceModel> get recentlyViewed => _spaces.take(2).toList();

  List<SpaceModel> get filteredSpaces {
    if (_searchQuery.isEmpty) return _spaces;
    return _spaces
        .where((s) =>
    s.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
        s.subtitle.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void toggleStar(SpaceModel space) {
    space.isStarred = !space.isStarred;
    notifyListeners();
  }

  Future<void> fetchSpaces() async {
    try {
      final response = await DioClient.dio.get('/spaces');
      final data = response.data['data'] as List<dynamic>? ?? [];
      _spaces
        ..clear()
        ..addAll(data.map((e) {
          final t = e as Map<String, dynamic>;
          return SpaceModel(
            name: t['name'] ?? '',
            subtitle: t['description'] ?? '',
            icon: Icons.groups_outlined,
            iconColor: Colors.blue,
          );
        }));
      notifyListeners();
    } catch (_) {}
  }
}