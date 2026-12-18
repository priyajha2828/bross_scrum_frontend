import 'package:flutter/material.dart';

import '../../../../resources/color/admin_color.dart';

class GoalCard extends StatelessWidget {
  final Map<String, dynamic> goal;

  const GoalCard({
    super.key,
    required this.goal,
  });

  Color _getStatusColor(
      BuildContext context,
      String status,
      ) {
    switch (status) {
      case "On Track":
        return AppColors.success(context);

      case "At Risk":
        return AppColors.warning(context);

      case "Completed":
        return AppColors.primary(context);

      default:
        return AppColors.grey(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final String status =
        goal["status"]?.toString() ?? "On Track";

    final double progress =
    (goal["progress"] ?? 0.0).toDouble();

    final Color statusColor =
    _getStatusColor(context, status);

    return Container(
      padding: const EdgeInsets.all(16),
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
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          // ==================================================
          // TOP
          // ==================================================

          Row(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.lightBlue(context),
                  borderRadius:
                  BorderRadius.circular(12),
                ),
                child: Icon(
                  goal["icon"] ??
                      Icons.flag_outlined,
                  color:
                  AppColors.primary(context),
                  size: 25,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      goal["title"]?.toString() ??
                          "Untitled Goal",
                      maxLines: 2,
                      overflow:
                      TextOverflow.ellipsis,
                      style: TextStyle(
                        color:
                        AppColors.black(context),
                        fontSize: 16,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      goal["description"]
                          ?.toString() ??
                          "No description",
                      maxLines: 2,
                      overflow:
                      TextOverflow.ellipsis,
                      style: TextStyle(
                        color:
                        AppColors.grey(context),
                        fontSize: 13,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),

              PopupMenuButton<String>(
                padding: EdgeInsets.zero,
                icon: Icon(
                  Icons.more_vert,
                  color:
                  AppColors.grey(context),
                ),
                onSelected: (value) {
                  // Handle edit/delete
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: "edit",
                    child: Row(
                      children: [
                        Icon(
                          Icons.edit_outlined,
                          size: 19,
                        ),
                        SizedBox(width: 10),
                        Text("Edit"),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: "delete",
                    child: Row(
                      children: [
                        Icon(
                          Icons.delete_outline,
                          size: 19,
                          color:
                          AppColors.danger(
                            context,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          "Delete",
                          style: TextStyle(
                            color:
                            AppColors.danger(
                              context,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 16),

          // ==================================================
          // CATEGORY + STATUS
          // ==================================================

          Row(
            children: [
              Container(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color:
                  AppColors.lightBlue(context),
                  borderRadius:
                  BorderRadius.circular(20),
                ),
                child: Text(
                  goal["category"]
                      ?.toString() ??
                      "General",
                  style: TextStyle(
                    color:
                    AppColors.primary(context),
                    fontSize: 11,
                    fontWeight:
                    FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Container(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color:
                  statusColor.withOpacity(0.10),
                  borderRadius:
                  BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 11,
                    fontWeight:
                    FontWeight.w600,
                  ),
                ),
              ),

              const Spacer(),

              Text(
                "${(progress * 100).round()}%",
                style: TextStyle(
                  color:
                  AppColors.black(context),
                  fontSize: 13,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // ==================================================
          // PROGRESS
          // ==================================================

          ClipRRect(
            borderRadius:
            BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              minHeight: 7,
              backgroundColor:
              AppColors.progressBackground(
                context,
              ),
              valueColor:
              AlwaysStoppedAnimation<Color>(
                statusColor,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // ==================================================
          // OWNER + DUE DATE
          // ==================================================

          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Icon(
                      Icons.person_outline,
                      size: 17,
                      color:
                      AppColors.grey(context),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        goal["owner"]?.toString() ??
                            "No owner",
                        overflow:
                        TextOverflow.ellipsis,
                        style: TextStyle(
                          color:
                          AppColors.grey(
                            context,
                          ),
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Row(
                  mainAxisAlignment:
                  MainAxisAlignment.end,
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 16,
                      color:
                      AppColors.grey(context),
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        goal["dueDate"]
                            ?.toString() ??
                            "Not set",
                        overflow:
                        TextOverflow.ellipsis,
                        style: TextStyle(
                          color:
                          AppColors.grey(
                            context,
                          ),
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}