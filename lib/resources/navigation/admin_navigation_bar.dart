

import 'package:BrossScrum/pages/Admin/inbox/inbox_screen.dart';
import 'package:BrossScrum/pages/Admin/project/admin_project.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../pages/Admin/goal/admin_goal.dart';
import '../../pages/Admin/home/admin_home.dart';
import '../../pages/Admin/team/admin_team.dart';
import '../color/custom_color.dart';

class AdminNavigationBar extends StatefulWidget {
  const AdminNavigationBar({super.key});

  @override
  State<AdminNavigationBar> createState() => _AdminNavigationBar();
}

class _AdminNavigationBar extends State<AdminNavigationBar> {

  int selectedIndex = 0;

  final List<Widget> pages = [
    AdminHomeScreen(),
    ProjectsScreen(),
    GoalsScreen(),
    TeamsScreen(),
    InboxScreen(),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
          backgroundColor: CustomColor.navBg(context),
          selectedItemColor: CustomColor.isDark(context)
              ? CustomColor.chipSelectedText(context)
              : CustomColor.primarySelectedBlue,
          unselectedItemColor: CustomColor.navUnselectedItem(context),
          selectedFontSize: 12,
          unselectedFontSize: 12,
          onTap: (index){
            setState(() {
              selectedIndex=index;
            });
          },
          currentIndex: selectedIndex,
          type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_outlined),
            activeIcon: Icon(Icons.assignment),
            label: "Projects",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.track_changes_outlined),
            activeIcon: Icon(Icons.track_changes),
            label: "Goals",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.groups_outlined),
            activeIcon: Icon(Icons.groups),
            label: "Teams",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            activeIcon: Icon(Icons.notifications),
            label: "Inbox",
          ),
        ],
      ) ,


    );
  }
}