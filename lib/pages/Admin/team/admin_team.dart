import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/Admin/team_provider/team_provider.dart';
import '../../../resources/card/admin_card/team_provider.dart';
import '../../../resources/color/admin_color.dart';


class TeamsScreen extends StatelessWidget {
  const TeamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TeamProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          backgroundColor:
          AppColors.background(context),

          // ==================================================
          // FAB
          // ==================================================

          floatingActionButton:
          FloatingActionButton(
            onPressed: () {
              _showCreateTeamDialog(
                context,
                provider,
              );
            },
            backgroundColor:
            AppColors.primary(context),
            child: Icon(
              Icons.add,
              color:
              AppColors.surface(context),
            ),
          ),

          body: SafeArea(
            child: Column(
              children: [
                // ==================================================
                // HEADER
                // ==================================================

                Padding(
                  padding:
                  const EdgeInsets.fromLTRB(
                    16,
                    12,
                    8,
                    8,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Teams",
                          style: TextStyle(
                            color:
                            AppColors.black(
                              context,
                            ),
                            fontSize: 26,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          _showSearchDialog(
                            context,
                            provider,
                          );
                        },
                        icon: Icon(
                          Icons.search,
                          color:
                          AppColors.black(
                            context,
                          ),
                        ),
                      ),

                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons
                              .notifications_none_outlined,
                          color:
                          AppColors.black(
                            context,
                          ),
                        ),
                      ),

                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.more_vert,
                          color:
                          AppColors.black(
                            context,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // ==================================================
                // SEARCH
                // ==================================================

                Padding(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 16,
                  ),
                  child: TextField(
                    onChanged:
                    provider.searchTeams,
                    decoration:
                    InputDecoration(
                      hintText:
                      "Search teams",
                      hintStyle: TextStyle(
                        color:
                        AppColors.grey(
                          context,
                        ),
                      ),
                      prefixIcon: Icon(
                        Icons.search,
                        color:
                        AppColors.grey(
                          context,
                        ),
                      ),
                      suffixIcon: provider
                          .searchQuery
                          .isNotEmpty
                          ? IconButton(
                        onPressed:
                        provider
                            .clearSearch,
                        icon: Icon(
                          Icons.close,
                          color:
                          AppColors
                              .grey(
                            context,
                          ),
                        ),
                      )
                          : null,
                      filled: true,
                      fillColor:
                      AppColors.surface(
                        context,
                      ),
                      border:
                      OutlineInputBorder(
                        borderRadius:
                        BorderRadius
                            .circular(12),
                        borderSide:
                        BorderSide(
                          color:
                          AppColors.border(
                            context,
                          ),
                        ),
                      ),
                      enabledBorder:
                      OutlineInputBorder(
                        borderRadius:
                        BorderRadius
                            .circular(12),
                        borderSide:
                        BorderSide(
                          color:
                          AppColors.border(
                            context,
                          ),
                        ),
                      ),
                      focusedBorder:
                      OutlineInputBorder(
                        borderRadius:
                        BorderRadius
                            .circular(12),
                        borderSide:
                        BorderSide(
                          color:
                          AppColors.primary(
                            context,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                // ==================================================
                // FILTERS
                // ==================================================

                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),
                    scrollDirection:
                    Axis.horizontal,
                    itemCount:
                    provider.filters.length,
                    separatorBuilder:
                        (_, __) =>
                    const SizedBox(
                      width: 8,
                    ),
                    itemBuilder:
                        (context, index) {
                      final filter =
                      provider.filters[
                      index];

                      final selected =
                          provider
                              .selectedFilter ==
                              filter;

                      return GestureDetector(
                        onTap: () {
                          provider
                              .changeFilter(
                            filter,
                          );
                        },
                        child:
                        AnimatedContainer(
                          duration:
                          const Duration(
                            milliseconds: 200,
                          ),
                          padding:
                          const EdgeInsets
                              .symmetric(
                            horizontal: 17,
                            vertical: 8,
                          ),
                          decoration:
                          BoxDecoration(
                            color: selected
                                ? AppColors
                                .primary(
                              context,
                            )
                                : AppColors
                                .surface(
                              context,
                            ),
                            borderRadius:
                            BorderRadius
                                .circular(
                              22,
                            ),
                            border:
                            Border.all(
                              color: selected
                                  ? AppColors
                                  .primary(
                                context,
                              )
                                  : AppColors
                                  .border(
                                context,
                              ),
                            ),
                          ),
                          child: Text(
                            filter,
                            style: TextStyle(
                              color: selected
                                  ? AppColors
                                  .surface(
                                context,
                              )
                                  : AppColors
                                  .black(
                                context,
                              ),
                              fontSize: 13,
                              fontWeight:
                              selected
                                  ? FontWeight
                                  .w600
                                  : FontWeight
                                  .w500,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 16),

                // ==================================================
                // COUNT + SORT
                // ==================================================

                Padding(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 16,
                  ),
                  child: Row(
                    children: [
                      Text(
                        "${provider.filteredTeams.length} Teams",
                        style: TextStyle(
                          color:
                          AppColors.black(
                            context,
                          ),
                          fontSize: 14,
                          fontWeight:
                          FontWeight.w600,
                        ),
                      ),

                      const Spacer(),

                      PopupMenuButton<String>(
                        padding: EdgeInsets.zero,
                        icon: Icon(
                          Icons.sort,
                          size: 21,
                          color:
                          AppColors.grey(
                            context,
                          ),
                        ),
                        onSelected: (value) {
                          provider
                              .sortTeams(value);
                        },
                        itemBuilder:
                            (context) =>
                        const [
                          PopupMenuItem(
                            value: "name",
                            child: Text(
                              "Sort by name",
                            ),
                          ),
                          PopupMenuItem(
                            value: "members",
                            child: Text(
                              "Sort by members",
                            ),
                          ),
                          PopupMenuItem(
                            value: "projects",
                            child: Text(
                              "Sort by projects",
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                // ==================================================
                // TEAM LIST
                // ==================================================

                Expanded(
                  child: provider.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : provider.errorMessage != null
                          ? Center(child: Text(provider.errorMessage!))
                          : provider.filteredTeams.isEmpty
                      ? _buildEmptyState(
                    context,
                    provider,
                  )
                      : RefreshIndicator(
                    color:
                    AppColors.primary(
                      context,
                    ),
                    onRefresh:
                    provider
                        .refreshTeams,
                    child:
                    ListView.separated(
                      padding:
                      const EdgeInsets
                          .fromLTRB(
                        16,
                        4,
                        16,
                        90,
                      ),
                      itemCount: provider
                          .filteredTeams
                          .length,
                      separatorBuilder:
                          (_, __) =>
                      const SizedBox(
                        height: 12,
                      ),
                      itemBuilder:
                          (context, index) {
                        return TeamCard(
                          team: provider
                              .filteredTeams[
                          index],
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ============================================================
  // EMPTY STATE
  // ============================================================

  Widget _buildEmptyState(
      BuildContext context,
      TeamProvider provider,
      ) {
    return Center(
      child: Padding(
        padding:
        const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration:
              BoxDecoration(
                color: AppColors
                    .primary(context)
                    .withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.groups_outlined,
                size: 40,
                color:
                AppColors.primary(
                  context,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "No teams found",
              style: TextStyle(
                color:
                AppColors.black(
                  context,
                ),
                fontSize: 18,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              provider.searchQuery
                  .isNotEmpty
                  ? "Try searching with a different keyword."
                  : "There are no teams in this category.",
              textAlign:
              TextAlign.center,
              style: TextStyle(
                color:
                AppColors.grey(
                  context,
                ),
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: () {
                _showCreateTeamDialog(
                  context,
                  provider,
                );
              },
              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                AppColors.primary(
                  context,
                ),
                foregroundColor:
                AppColors.white,
              ),
              icon: const Icon(
                Icons.add,
              ),
              label: const Text(
                "Create Team",
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // CREATE TEAM DIALOG
  // ============================================================

  void _showCreateTeamDialog(
      BuildContext context,
      TeamProvider provider,
      ) {
    final nameController =
    TextEditingController();

    final descriptionController =
    TextEditingController();

    final leadController =
    TextEditingController();

    final formKey =
    GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor:
          AppColors.surface(context),
          shape:
          RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(
              18,
            ),
          ),
          title: Text(
            "Create Team",
            style: TextStyle(
              color:
              AppColors.black(
                context,
              ),
              fontWeight:
              FontWeight.bold,
            ),
          ),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize:
                MainAxisSize.min,
                children: [
                  TextFormField(
                    controller:
                    nameController,
                    decoration:
                    _inputDecoration(
                      context,
                      "Team name",
                      Icons.groups_outlined,
                    ),
                    validator: (value) {
                      if (value == null ||
                          value
                              .trim()
                              .isEmpty) {
                        return "Enter team name";
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 12),

                  TextFormField(
                    controller:
                    descriptionController,
                    maxLines: 3,
                    decoration:
                    _inputDecoration(
                      context,
                      "Description",
                      Icons
                          .description_outlined,
                    ),
                  ),

                  const SizedBox(height: 12),

                  TextFormField(
                    controller:
                    leadController,
                    decoration:
                    _inputDecoration(
                      context,
                      "Team lead",
                      Icons.person_outline,
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  dialogContext,
                );
              },
              child: Text(
                "Cancel",
                style: TextStyle(
                  color:
                  AppColors.grey(
                    context,
                  ),
                ),
              ),
            ),

            ElevatedButton(
              onPressed: () {
                if (!formKey
                    .currentState!
                    .validate()) {
                  return;
                }

                provider.addTeam(
                  name: nameController
                      .text
                      .trim(),
                  description:
                  descriptionController
                      .text
                      .trim(),
                  lead: leadController
                      .text
                      .trim(),
                );

                Navigator.pop(
                  dialogContext,
                );

                ScaffoldMessenger
                    .of(context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      "Team created successfully",
                    ),
                  ),
                );
              },
              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                AppColors.primary(
                  context,
                ),
                foregroundColor:
                AppColors.white,
              ),
              child:
              const Text("Create"),
            ),
          ],
        );
      },
    );
  }

  // ============================================================
  // SEARCH DIALOG
  // ============================================================

  void _showSearchDialog(
      BuildContext context,
      TeamProvider provider,
      ) {
    final controller =
    TextEditingController(
      text: provider.searchQuery,
    );

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor:
          AppColors.surface(context),
          title: Text(
            "Search Teams",
            style: TextStyle(
              color:
              AppColors.black(context),
              fontWeight:
              FontWeight.bold,
            ),
          ),
          content: TextField(
            controller: controller,
            autofocus: true,
            onChanged:
            provider.searchTeams,
            decoration:
            _inputDecoration(
              context,
              "Search teams",
              Icons.search,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  dialogContext,
                );
              },
              child: Text(
                "Done",
                style: TextStyle(
                  color:
                  AppColors.primary(
                    context,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ============================================================
  // INPUT DECORATION
  // ============================================================

  InputDecoration _inputDecoration(
      BuildContext context,
      String label,
      IconData icon,
      ) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(
        color:
        AppColors.grey(context),
      ),
      prefixIcon: Icon(
        icon,
        color:
        AppColors.grey(context),
      ),
      enabledBorder:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(10),
        borderSide: BorderSide(
          color:
          AppColors.border(context),
        ),
      ),
      focusedBorder:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(10),
        borderSide: BorderSide(
          color:
          AppColors.primary(context),
        ),
      ),
    );
  }
}