import 'package:flutter/material.dart';

import '../../../resources/color/admin_color.dart';

class TeamCard extends StatelessWidget {
  final Map<String, dynamic> team;

  const TeamCard({
    super.key,
    required this.team,
  });

  Color _getStatusColor(
      BuildContext context,
      String status,
      ) {
    switch (status) {
      case "Active":
        return AppColors.success(context);

      case "Inactive":
        return AppColors.grey(context);

      default:
        return AppColors.grey(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final String status =
        team["status"]?.toString() ?? "Inactive";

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
          // TOP ROW
          // ==================================================

          Row(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color:
                  AppColors.lightBlue(context),
                  borderRadius:
                  BorderRadius.circular(13),
                ),
                child: Icon(
                  team["icon"] ??
                      Icons.groups_outlined,
                  color:
                  AppColors.primary(context),
                  size: 26,
                ),
              ),

              const SizedBox(width: 12),

              // Team name + description
              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      team["name"]?.toString() ??
                          "Unnamed Team",
                      maxLines: 1,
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
                      team["description"]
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

              // More menu
              PopupMenuButton<String>(
                padding: EdgeInsets.zero,
                icon: Icon(
                  Icons.more_vert,
                  color:
                  AppColors.grey(context),
                ),
                onSelected: (value) {
                  if (value == "edit") {
                    // Edit team
                  }

                  if (value == "delete") {
                    // Delete team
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
          // STATUS
          // ==================================================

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

          const SizedBox(height: 16),

          // ==================================================
          // MEMBERS + PROJECTS
          // ==================================================

          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Icon(
                      Icons.people_outline,
                      size: 18,
                      color:
                      AppColors.grey(context),
                    ),

                    const SizedBox(width: 6),

                    Text(
                      "${team["members"] ?? 0} members",
                      style: TextStyle(
                        color:
                        AppColors.grey(context),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Row(
                  children: [
                    Icon(
                      Icons.folder_outlined,
                      size: 18,
                      color:
                      AppColors.grey(context),
                    ),

                    const SizedBox(width: 6),

                    Text(
                      "${team["projects"] ?? 0} projects",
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

          const SizedBox(height: 12),

          // ==================================================
          // TEAM LEAD
          // ==================================================

          Row(
            children: [
              Icon(
                Icons.person_outline,
                size: 17,
                color:
                AppColors.grey(context),
              ),

              const SizedBox(width: 6),

              Text(
                "Lead: ",
                style: TextStyle(
                  color:
                  AppColors.grey(context),
                  fontSize: 12,
                ),
              ),

              Expanded(
                child: Text(
                  team["lead"]?.toString() ??
                      "Not assigned",
                  maxLines: 1,
                  overflow:
                  TextOverflow.ellipsis,
                  style: TextStyle(
                    color:
                    AppColors.black(context),
                    fontSize: 12,
                    fontWeight:
                    FontWeight.w600,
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