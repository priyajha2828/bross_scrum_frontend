import 'package:BrossScrum/routes/app_route.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../../../../../services/dio_client.dart';

class DashboardModel {
  final String name;
  final bool isStarred;

  const DashboardModel({required this.name, this.isStarred = false});
}

class ActivityItem {
  final String userInitials;
  final Color avatarColor;
  final String userName;
  final String action;
  final String issueKey;
  final String issueTitle;
  final IconData issueIcon;
  final Color issueIconColor;
  final Color issueIconBg;
  final String date;
  final bool isToday;
  final void Function(BuildContext context)? onTap;

  const ActivityItem({
    required this.userInitials,
    required this.avatarColor,
    required this.userName,
    required this.action,
    required this.issueKey,
    required this.issueTitle,
    required this.issueIcon,
    required this.issueIconColor,
    required this.issueIconBg,
    required this.date,
    required this.isToday,
   this.onTap,
  });
}

class DashboardsProvider extends ChangeNotifier {
  DashboardsProvider() { fetchActivity(); }

  final List<DashboardModel> _dashboards = [];

  List<DashboardModel> get dashboards => _dashboards;

  List<DashboardModel> get starredDashboards =>
      _dashboards.where((d) => d.isStarred).toList();

  String _selectedDashboard = 'Default dashboard';
  String get selectedDashboard => _selectedDashboard;

  void selectDashboard(String name) {
    _selectedDashboard = name;
    notifyListeners();
  }


  final List<Map<String, dynamic>> assignedToMe = [];


  List<ActivityItem> activityItems = [];

  String lastRefreshed = 'just now';

  Future<void> fetchActivity() async {
    try {
      final response = await DioClient.dio.get('/dashboard/activity');
      final data = response.data['data'] as List<dynamic>? ?? [];
      activityItems = data.map<ActivityItem>((e) {
        final n = e as Map<String, dynamic>;
        return ActivityItem(
          userInitials: 'U',
          avatarColor: const Color(0xFF5B21B6),
          userName: 'System',
          action: 'notified',
          issueKey: '',
          issueTitle: n['title'] ?? '',
          issueIcon: Icons.notifications_none_outlined,
          issueIconColor: const Color(0xFFB554E0),
          issueIconBg: const Color(0xFFEDE9FE),
          date: '',
          isToday: true,
        );
      }).toList();
      notifyListeners();
    } catch (_) {}
  }
}