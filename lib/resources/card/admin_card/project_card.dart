import 'package:flutter/material.dart';

import '../../color/admin_color.dart';

class ProjectCard extends StatelessWidget {
  final Map<String, dynamic> project;

  const ProjectCard({
    super.key,
    required this.project,
  });

  Color _getStatusColor(
      BuildContext context,
      String status,
      ) {
    switch (status) {
      case "Active":
        return AppColors.success(context);

      case "Completed":
        return AppColors.primary(context);

      case "Archived":
        return AppColors.archived(context);

      case "Pending":
        return AppColors.pending(context);

      default:
        return AppColors.grey(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final String status =
        project["status"]?.toString() ?? "Pending";

    final double progress =
    (project["progress"] ?? 0.0).toDouble();

    final Color statusColor =
    _getStatusColor(context, status);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground(context),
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
          // TOP ROW
          // ==================================================

          Row(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              // Project Icon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color:
                  AppColors.projectIconBackground(
                    context,
                  ),
                  borderRadius:
                  BorderRadius.circular(12),
                ),
                child: Icon(
                  project["icon"] ?? Icons.folder_outlined,
                  color:
                  AppColors.projectIcon(context),
                  size: 25,
                ),
              ),

              const SizedBox(width: 12),

              // Project Information
              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      project["name"]?.toString() ??
                          "Untitled Project",
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight:
                        FontWeight.bold,
                        color:
                        AppColors.textPrimary(
                          context,
                        ),
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      project["description"]
                          ?.toString() ??
                          "No description",
                      maxLines: 2,
                      overflow:
                      TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        color:
                        AppColors.textSecondary(
                          context,
                        ),
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // More Menu
              PopupMenuButton<String>(
                padding: EdgeInsets.zero,
                icon: Icon(
                  Icons.more_vert,
                  color:
                  AppColors.textSecondary(
                    context,
                  ),
                ),
                onSelected: (value) {
                  if (value == "edit") {
                    // Edit project
                  } else if (value == "delete") {
                    // Delete project
                  }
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
          // STATUS + PROGRESS %
          // ==================================================

          Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
            children: [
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
                    fontSize: 12,
                    fontWeight:
                    FontWeight.w600,
                  ),
                ),
              ),

              Text(
                "${(progress * 100).round()}%",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight:
                  FontWeight.w600,
                  color:
                  AppColors.textPrimary(
                    context,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // ==================================================
          // PROGRESS BAR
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
          // MEMBERS + TASKS
          // ==================================================

          Row(
            children: [
              // Members
              Expanded(
                child: Row(
                  children: [
                    Icon(
                      Icons.people_outline,
                      size: 18,
                      color:
                      AppColors.textSecondary(
                        context,
                      ),
                    ),

                    const SizedBox(width: 6),

                    Text(
                      "${project["members"] ?? 0} members",
                      style: TextStyle(
                        fontSize: 12,
                        color:
                        AppColors.textSecondary(
                          context,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Tasks
              Expanded(
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      size: 18,
                      color:
                      AppColors.textSecondary(
                        context,
                      ),
                    ),

                    const SizedBox(width: 6),

                    Text(
                      "${project["tasks"] ?? 0} tasks",
                      style: TextStyle(
                        fontSize: 12,
                        color:
                        AppColors.textSecondary(
                          context,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // ==================================================
          // DUE DATE
          // ==================================================

          Row(
            children: [
              Icon(
                Icons.calendar_today_outlined,
                size: 16,
                color:
                AppColors.textSecondary(
                  context,
                ),
              ),

              const SizedBox(width: 6),

              Text(
                "Due ${project["dueDate"] ?? "Not set"}",
                style: TextStyle(
                  fontSize: 12,
                  color:
                  AppColors.textSecondary(
                    context,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}