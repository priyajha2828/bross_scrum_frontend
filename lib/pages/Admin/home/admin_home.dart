import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/Admin/home_provider/home_provider.dart';
import '../../../providers/User/account_screen_provider/settings/settings_provider/settings_provider.dart';
import '../../../resources/card/admin_card/admin_custom_card.dart';
import '../../../resources/color/admin_color.dart';
import '../../../routes/app_route.dart';

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminHomeProvider>(
      builder: (context, provider, child) {
        final settingsProvider = context.watch<SettingsProvider>();

        final bool isDark =
            Theme.of(context).brightness == Brightness.dark;

        return Scaffold(
          backgroundColor: AppColors.background(context),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ====================================================
                  // HEADER
                  // ====================================================

                  Row(
                    children: [

                      // Profile
                      const CircleAvatar(
                        radius: 22,
                        backgroundImage: AssetImage(
                          "assets/images/profile.png",
                        ),
                      ),

                      const SizedBox(width: 12),

                      // Title
                      Expanded(
                        child: Text(
                          "For you",
                          style: TextStyle(
                            color: AppColors.black(context),
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      // =================================================
                      // SEARCH
                      // =================================================

                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.search,
                          color: AppColors.black(context),
                        ),
                      ),

                      // =================================================
                      // THEME CHANGER
                      // =================================================

                      IconButton(
                        tooltip: isDark
                            ? 'Switch to light mode'
                            : 'Switch to dark mode',

                        onPressed: () {
                          settingsProvider.updateTheme(
                            isDark
                                ? ThemeMode.light
                                : ThemeMode.dark,
                          );
                        },

                        icon: AnimatedSwitcher(
                          duration: const Duration(
                            milliseconds: 250,
                          ),

                          transitionBuilder:
                              (child, animation) {
                            return RotationTransition(
                              turns: animation,
                              child: FadeTransition(
                                opacity: animation,
                                child: child,
                              ),
                            );
                          },

                          child: Icon(
                            isDark
                                ? Icons.light_mode_rounded
                                : Icons.dark_mode_rounded,
                            key: ValueKey(isDark),
                            color: AppColors.black(context),
                          ),
                        ),
                      ),

                      // =================================================
                      // NOTIFICATION
                      // =================================================

                      IconButton(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            AppRoute.inboxscreen,
                          );
                        },
                        icon: Icon(
                          Icons.notifications_none_rounded,
                          color: AppColors.black(context),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // ====================================================
                  // YOUR APPS
                  // ====================================================

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [

                      Text(
                        "Your apps",
                        style: TextStyle(
                          color: AppColors.black(context),
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),

                      // View all
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            AppRoute.appscreen,
                          );
                        },
                        child: Text(
                          "View all",
                          style: TextStyle(
                            color: AppColors.primary(context),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  // ====================================================
                  // APP CARDS
                  // ====================================================

                  SizedBox(
                    height: 110,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: provider.apps.length,

                      separatorBuilder: (_, __) =>
                      const SizedBox(width: 12),

                      itemBuilder: (_, index) {
                        final app = provider.apps[index];

                        return AppCard(
                          app: app,

                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              app["route"],
                            );
                          },
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 25),

                  // ====================================================
                  // FREQUENTLY VISITED
                  // ====================================================

                  Text(
                    "Frequently visited",
                    style: TextStyle(
                      color: AppColors.black(context),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 15),

                  ListView.builder(
                    shrinkWrap: true,
                    physics:
                    const NeverScrollableScrollPhysics(),

                    itemCount:
                    provider.frequentlyVisited.length,

                    itemBuilder: (_, index) {
                      final item =
                      provider.frequentlyVisited[index];

                      return Padding(
                        padding:
                        const EdgeInsets.only(bottom: 12),

                        child: FrequentlyVisitedCard(
                          item: item,

                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              item["route"],
                            );
                          },
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 25),

                  // ====================================================
                  // RECENT ACTIVITY
                  // ====================================================

                  Text(
                    "Recent activity",
                    style: TextStyle(
                      color: AppColors.black(context),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 15),

                  ListView.builder(
                    shrinkWrap: true,
                    physics:
                    const NeverScrollableScrollPhysics(),

                    itemCount:
                    provider.activities.length,

                    itemBuilder: (_, index) {
                      final activity = provider.activities[index];

                      return Padding(
                        padding:
                        const EdgeInsets.only(bottom: 12),

                        child: ActivityCard(
                          activity: activity,

                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              activity["route"],
                            );
                          }
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 25),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}