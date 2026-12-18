import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


import '../../../providers/Admin/goal_provider/goal-provider.dart';
import '../../../resources/card/admin_card/goal_card.dart';
import '../../../resources/color/admin_color.dart';


class GoalsScreen extends StatelessWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GoalProvider>(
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
              _showCreateGoalDialog(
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
                          "Goals",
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
                    provider.searchGoals,
                    decoration:
                    InputDecoration(
                      hintText:
                      "Search goals",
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
                            horizontal: 16,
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
                        "${provider.filteredGoals.length} Goals",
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
                              .sortGoals(value);
                        },
                        itemBuilder:
                            (context) =>
                        const [
                          PopupMenuItem(
                            value: "title",
                            child: Text(
                              "Sort by title",
                            ),
                          ),
                          PopupMenuItem(
                            value: "progress",
                            child: Text(
                              "Sort by progress",
                            ),
                          ),
                          PopupMenuItem(
                            value: "status",
                            child: Text(
                              "Sort by status",
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                // ==================================================
                // GOAL LIST
                // ==================================================

                Expanded(
                  child: provider.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : provider.errorMessage != null
                          ? Center(child: Text(provider.errorMessage!))
                          : provider.filteredGoals.isEmpty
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
                        .refreshGoals,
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
                          .filteredGoals
                          .length,
                      separatorBuilder:
                          (_, __) =>
                      const SizedBox(
                        height: 12,
                      ),
                      itemBuilder:
                          (context, index) {
                        return GoalCard(
                          goal: provider
                              .filteredGoals[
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
      GoalProvider provider,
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
                Icons.flag_outlined,
                size: 40,
                color:
                AppColors.primary(
                  context,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "No goals found",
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
                  : "There are no goals in this category.",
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
                _showCreateGoalDialog(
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
                "Create Goal",
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // CREATE GOAL DIALOG
  // ============================================================

  void _showCreateGoalDialog(
      BuildContext context,
      GoalProvider provider,
      ) {
    final titleController =
    TextEditingController();

    final descriptionController =
    TextEditingController();

    final categoryController =
    TextEditingController();

    final dueDateController =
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
            "Create Goal",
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
                    titleController,
                    decoration:
                    _inputDecoration(
                      context,
                      "Goal title",
                      Icons.flag_outlined,
                    ),
                    validator: (value) {
                      if (value == null ||
                          value
                              .trim()
                              .isEmpty) {
                        return "Enter goal title";
                      }
                      return null;
                    },
                  ),

                  const SizedBox(
                    height: 12,
                  ),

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

                  const SizedBox(
                    height: 12,
                  ),

                  TextFormField(
                    controller:
                    categoryController,
                    decoration:
                    _inputDecoration(
                      context,
                      "Category",
                      Icons.category_outlined,
                    ),
                  ),

                  const SizedBox(
                    height: 12,
                  ),

                  TextFormField(
                    controller:
                    dueDateController,
                    decoration:
                    _inputDecoration(
                      context,
                      "Due date",
                      Icons
                          .calendar_today_outlined,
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

                provider.addGoal(
                  title: titleController
                      .text
                      .trim(),
                  description:
                  descriptionController
                      .text
                      .trim(),
                  category:
                  categoryController
                      .text
                      .trim()
                      .isEmpty
                      ? "General"
                      : categoryController
                      .text
                      .trim(),
                  dueDate:
                  dueDateController
                      .text
                      .trim()
                      .isEmpty
                      ? "Not set"
                      : dueDateController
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
                      "Goal created successfully",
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
      GoalProvider provider,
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
            "Search Goals",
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
            provider.searchGoals,
            decoration:
            _inputDecoration(
              context,
              "Search goals",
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