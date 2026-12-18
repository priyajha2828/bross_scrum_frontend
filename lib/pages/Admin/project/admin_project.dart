import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/Admin/project_provider/project_provider.dart';
import '../../../resources/card/admin_card/project_card.dart';
import '../../../resources/color/admin_color.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProjectProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          backgroundColor: AppColors.background(context),

          // ============================================
          // FLOATING ACTION BUTTON
          // ============================================
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              _showCreateProjectDialog(context, provider);
            },
            backgroundColor: AppColors.primary(context),
            elevation: 4,
            child: Icon(Icons.add, color: AppColors.surface(context)),
          ),

          body: SafeArea(
            child: Column(
              children: [
                // ========================================
                // HEADER
                // ========================================
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Projects',
                          style: TextStyle(
                            color: AppColors.black(context),
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      // Search icon
                      IconButton(
                        onPressed: () {
                          _showSearchDialog(context, provider);
                        },
                        icon: Icon(
                          Icons.search,
                          color: AppColors.black(context),
                        ),
                      ),

                      // Notification icon
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.notifications_none_outlined,
                          color: AppColors.black(context),
                        ),
                      ),

                      // More icon
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.more_vert,
                          color: AppColors.black(context),
                        ),
                      ),
                    ],
                  ),
                ),

                // ========================================
                // SEARCH FIELD
                // ========================================
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextField(
                    onChanged: provider.searchProjects,
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      hintText: 'Search projects',
                      hintStyle: TextStyle(
                        color: AppColors.grey(context),
                        fontSize: 14,
                      ),

                      prefixIcon: Icon(
                        Icons.search,
                        size: 21,
                        color: AppColors.grey(context),
                      ),

                      suffixIcon: provider.searchQuery.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                provider.searchProjects('');
                              },
                              icon: Icon(
                                Icons.close,
                                size: 19,
                                color: AppColors.grey(context),
                              ),
                            )
                          : null,

                      filled: true,
                      fillColor: AppColors.surface(context),

                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: AppColors.border(context),
                        ),
                      ),

                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: AppColors.border(context),
                        ),
                      ),

                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: AppColors.primary(context),
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                // ========================================
                // FILTER CHIPS
                // ========================================
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    itemCount: provider.filters.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final filter = provider.filters[index];

                      final isSelected = provider.selectedFilter == filter;

                      return GestureDetector(
                        onTap: () {
                          provider.changeFilter(filter);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 17,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primary(context)
                                : AppColors.surface(context),
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.primary(context)
                                  : AppColors.border(context),
                            ),
                          ),
                          child: Text(
                            filter,
                            style: TextStyle(
                              color: isSelected
                                  ? AppColors.surface(context)
                                  : AppColors.black(context),
                              fontSize: 13,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 16),

                // ========================================
                // PROJECT COUNT
                // ========================================
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Text(
                        '${provider.filteredProjects.length} Projects',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.black(context),
                        ),
                      ),

                      const Spacer(),

                      PopupMenuButton<String>(
                        padding: EdgeInsets.zero,
                        icon: Icon(
                          Icons.sort,
                          size: 21,
                          color: AppColors.grey(context),
                        ),
                        onSelected: (value) {
                          provider.sortProjects(value);
                        },
                        itemBuilder: (context) {
                          return const [
                            PopupMenuItem(
                              value: 'name',
                              child: Text('Sort by name'),
                            ),
                            PopupMenuItem(
                              value: 'progress',
                              child: Text('Sort by progress'),
                            ),
                            PopupMenuItem(
                              value: 'status',
                              child: Text('Sort by status'),
                            ),
                          ];
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                // ========================================
                // PROJECT LIST
                // ========================================
                Expanded(
                  child: provider.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : provider.errorMessage != null
                          ? Center(child: Text(provider.errorMessage!))
                          : provider.filteredProjects.isEmpty
                              ? _buildEmptyState(context, provider)
                              : RefreshIndicator(
                          color: AppColors.primary(context),
                          onRefresh: () async {
                            await provider.refreshProjects();
                          },
                          child: ListView.separated(
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 90),
                            itemCount: provider.filteredProjects.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final project = provider.filteredProjects[index];

                              return ProjectCard(project: project);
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

  // ============================================
  // EMPTY STATE
  // ============================================

  Widget _buildEmptyState(BuildContext context, ProjectProvider provider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.primary(context).withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.folder_open_outlined,
                size: 40,
                color: AppColors.primary(context),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              'No projects found',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.black(context),
              ),
            ),

            const SizedBox(height: 8),

            Text(
              provider.searchQuery.isNotEmpty
                  ? 'Try searching with a different keyword.'
                  : 'There are no projects in this category.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: AppColors.grey(context)),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: () {
                _showCreateProjectDialog(context, provider);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary(context),
                foregroundColor: AppColors.surface(context),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              icon: Icon(Icons.add, color: AppColors.surface(context)),
              label: Text(
                'Create Project',
                style: TextStyle(color: AppColors.surface(context)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================
  // CREATE PROJECT DIALOG
  // ============================================

  void _showCreateProjectDialog(
    BuildContext context,
    ProjectProvider provider,
  ) {
    final nameController = TextEditingController();

    final descriptionController = TextEditingController();

    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.surface(context),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: Text(
            'Create Project',
            style: TextStyle(
              color: AppColors.black(context),
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: 'Project name',
                    labelStyle: TextStyle(color: AppColors.grey(context)),
                    prefixIcon: Icon(
                      Icons.folder_outlined,
                      color: AppColors.grey(context),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: AppColors.border(context)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: AppColors.primary(context)),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Enter project name';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: descriptionController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: 'Description',
                    labelStyle: TextStyle(color: AppColors.grey(context)),
                    prefixIcon: Icon(
                      Icons.description_outlined,
                      color: AppColors.grey(context),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: AppColors.border(context)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: AppColors.primary(context)),
                    ),
                  ),
                ),
              ],
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text(
                'Cancel',
                style: TextStyle(color: AppColors.grey(context)),
              ),
            ),

            ElevatedButton(
              onPressed: () {
                if (!formKey.currentState!.validate()) {
                  return;
                }

                provider.addProject(
                  name: nameController.text.trim(),
                  description: descriptionController.text.trim(),
                );

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: AppColors.primary(context),
                    content: Text(
                      'Project created successfully',
                      style: TextStyle(color: AppColors.surface(context)),
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary(context),
                foregroundColor: AppColors.white,
              ),
              child: Text(
                'Create',
                style: TextStyle(color: AppColors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  // ============================================
  // SEARCH DIALOG
  // ============================================

  void _showSearchDialog(BuildContext context, ProjectProvider provider) {
    final controller = TextEditingController(text: provider.searchQuery);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.surface(context),
          title: Text(
            'Search Projects',
            style: TextStyle(
              color: AppColors.black(context),
              fontWeight: FontWeight.bold,
            ),
          ),
          content: TextField(
            controller: controller,
            autofocus: true,
            style: TextStyle(color: AppColors.black(context)),
            decoration: InputDecoration(
              hintText: 'Enter project name',
              hintStyle: TextStyle(color: AppColors.grey(context)),
              prefixIcon: Icon(Icons.search, color: AppColors.grey(context)),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AppColors.border(context)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AppColors.primary(context)),
              ),
            ),
            onChanged: provider.searchProjects,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text(
                'Done',
                style: TextStyle(color: AppColors.primary(context)),
              ),
            ),
          ],
        );
      },
    );
  }
}
