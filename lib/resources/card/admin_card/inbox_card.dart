import 'package:flutter/material.dart';

import '../../../resources/color/admin_color.dart';

class InboxCard extends StatelessWidget {
  final Map<String, dynamic> message;
  final VoidCallback? onTap;

  const InboxCard({
    super.key,
    required this.message,
    this.onTap,
  });

  Color _getIconColor(
      BuildContext context,
      String type,
      ) {
    switch (type) {
      case "mention":
        return AppColors.primary(context);

      case "document":
        return AppColors.success(context);

      case "issue":
        return const Color(0xFF8B3DFF);

      case "comment":
        return AppColors.primary(context);

      default:
        return AppColors.primary(context);
    }
  }

  Color _getIconBackground(
      BuildContext context,
      String type,
      ) {
    switch (type) {
      case "mention":
        return AppColors.primaryLight(context);

      case "document":
        return AppColors.success(context)
            .withOpacity(0.12);

      case "issue":
        return const Color(0xFFF1E5FF);

      case "comment":
        return AppColors.primaryLight(context);

      default:
        return AppColors.primaryLight(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool unread =
        message["unread"] == true;

    final String iconType =
        message["iconType"]?.toString() ?? "";

    final Color iconColor =
    _getIconColor(context, iconType);

    final Color iconBackground =
    _getIconBackground(
      context,
      iconType,
    );

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 14,
        ),
        padding: const EdgeInsets.fromLTRB(
          28,
          28,
          20,
          28,
        ),
        decoration: BoxDecoration(
          color: AppColors.surface(context),
          borderRadius:
          BorderRadius.circular(14),
          border: Border.all(
            color: AppColors.border(context),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(
                0.025,
              ),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Stack(
          children: [
            // ==================================================
            // UNREAD DOT
            // ==================================================

            if (unread)
              Positioned(
                left: -12,
                top: 4,
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color:
                    AppColors.primary(
                      context,
                    ),
                    shape: BoxShape.circle,
                  ),
                ),
              ),

            // ==================================================
            // CONTENT
            // ==================================================

            Row(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                // Icon
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: iconBackground,
                    borderRadius:
                    BorderRadius.circular(8),
                  ),
                  child: Icon(
                    message["icon"] ??
                        Icons.notifications_none,
                    color: iconColor,
                    size: 34,
                  ),
                ),

                const SizedBox(width: 22),

                // Text
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        message["title"]
                            ?.toString() ??
                            "Notification",
                        style: TextStyle(
                          color:
                          AppColors.textPrimary(
                            context,
                          ),
                          fontSize: 17,
                          fontWeight:
                          FontWeight.w600,
                          height: 1.35,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        message["subtitle"]
                            ?.toString() ??
                            "",
                        style: TextStyle(
                          color:
                          AppColors.textSecondary(
                            context,
                          ),
                          fontSize: 14,
                          height: 1.3,
                        ),
                      ),

                      const SizedBox(height: 14),

                      Text(
                        message["description"]
                            ?.toString() ??
                            "",
                        maxLines: 2,
                        overflow:
                        TextOverflow.ellipsis,
                        style: TextStyle(
                          color:
                          AppColors.textPrimary(
                            context,
                          ),
                          fontSize: 15,
                          height: 1.55,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}