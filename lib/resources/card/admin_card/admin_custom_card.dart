import 'package:flutter/material.dart';

import '../../color/admin_color.dart';

// ============================================================
// APP CARD
// ============================================================

class AppCard extends StatelessWidget {
  final Map<String, dynamic> app;
  final VoidCallback? onTap;

  const AppCard({
    super.key,
    required this.app,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color appColor =
        app["color"] ?? AppColors.primary(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),

        child: Container(
          width: 95,
          padding: const EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 12,
          ),
          decoration: BoxDecoration(
            color: AppColors.surface(context),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.border(context),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: appColor.withOpacity(0.15),
                child: Image.asset(
                  app["icon"] ?? "",
                  width: 24,
                  height: 24,
                  errorBuilder: (_, __, ___) {
                    return Icon(
                      Icons.apps,
                      color: appColor,
                      size: 24,
                    );
                  },
                ),
              ),

              const SizedBox(height: 10),

              Text(
                app["title"]?.toString() ?? "App",
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.black(context),
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// FREQUENTLY VISITED CARD
// ============================================================

class FrequentlyVisitedCard extends StatelessWidget {
  final Map<String, dynamic> item;
  final VoidCallback? onTap;

  const FrequentlyVisitedCard({
    super.key,
    required this.item,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color itemColor =
        item["color"] ?? AppColors.primary(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),

        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surface(context),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: AppColors.border(context),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [

              // ==================================================
              // ICON
              // ==================================================

              CircleAvatar(
                radius: 24,
                backgroundColor:
                itemColor.withOpacity(0.12),
                child: Icon(
                  item["icon"] ?? Icons.apps,
                  color: itemColor,
                  size: 22,
                ),
              ),

              const SizedBox(width: 14),

              // ==================================================
              // CONTENT
              // ==================================================

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      item["title"]?.toString() ??
                          "Untitled",
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      style: TextStyle(
                        color:
                        AppColors.black(context),
                        fontWeight:
                        FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      item["subtitle"]?.toString() ??
                          "",
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      style: TextStyle(
                        color:
                        AppColors.grey(context),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // ==================================================
              // ARROW
              // ==================================================

              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppColors.grey(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// ACTIVITY CARD
// ============================================================

class ActivityCard extends StatelessWidget {
  final Map<String, dynamic> activity;
  final VoidCallback? onTap;

  const ActivityCard({
    super.key,
    required this.activity,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),

        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surface(context),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: AppColors.border(context),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              // ==================================================
              // ACTIVITY ICON
              // ==================================================

              CircleAvatar(
                radius: 22,
                backgroundColor:
                AppColors.primary(context)
                    .withOpacity(0.10),

                child: Icon(
                  activity["icon"] ??
                      Icons.notifications_none,
                  color: AppColors.primary(context),
                  size: 22,
                ),
              ),

              const SizedBox(width: 14),

              // ==================================================
              // ACTIVITY CONTENT
              // ==================================================

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      activity["title"]?.toString() ??
                          "Activity",
                      maxLines: 2,
                      overflow:
                      TextOverflow.ellipsis,
                      style: TextStyle(
                        color:
                        AppColors.black(context),
                        fontWeight:
                        FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      activity["time"]?.toString() ??
                          "",
                      style: TextStyle(
                        color:
                        AppColors.grey(context),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}