import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/Admin/inbox_provider/inbox_provider.dart';
import '../../../resources/card/admin_card/inbox_card.dart';
import '../../../resources/color/admin_color.dart';

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<InboxProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          backgroundColor: AppColors.background(context),

          body: SafeArea(
            child: Column(
              children: [
                // ==================================================
                // HEADER
                // ==================================================
                Container(
                  height: 78,
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  decoration: BoxDecoration(
                    color: AppColors.surface(context),
                    border: Border(
                      bottom: BorderSide(color: AppColors.border(context)),
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        "Inbox",
                        style: TextStyle(
                          color: AppColors.black(context),
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const Spacer(),

                      // Profile
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color:Colors.cyan[700],
                          borderRadius: BorderRadius.circular(18),
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          "PJ",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // ==================================================
                // TABS
                // ==================================================
                Container(
                  margin: const EdgeInsets.fromLTRB(28, 30, 28, 28),
                  height: 64,
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight(context),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: provider.tabs.map((tab) {
                      final bool selected = provider.selectedTab == tab;

                      return Expanded(
                        child: GestureDetector(
                          onTap: () {
                            provider.changeTab(tab);
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: selected
                                  ? AppColors.surface(context)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: selected
                                  ? [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.08),
                                        blurRadius: 5,
                                        offset: const Offset(0, 2),
                                      ),
                                    ]
                                  : null,
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              tab,
                              style: TextStyle(
                                color: selected
                                    ? AppColors.primary(context)
                                    : AppColors.black(context),
                                fontSize: 18,
                                fontWeight: selected
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                // ==================================================
                // MESSAGE LIST
                // ==================================================
                Expanded(
                  child: provider.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : provider.errorMessage != null
                          ? Center(child: Text(provider.errorMessage!))
                          : provider.filteredMessages.isEmpty
                              ? _buildEmptyState(context)
                              : RefreshIndicator(
                          color: AppColors.primary(context),
                          onRefresh: provider.refreshInbox,
                          child: ListView.separated(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.only(bottom: 100),
                            itemCount: provider.filteredMessages.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 22),
                            itemBuilder: (context, index) {
                              final message = provider.filteredMessages[index];

                              return InboxCard(
                                message: message,
                                onTap: () {
                                  final actualIndex = provider.messages.indexOf(
                                    message,
                                  );

                                  provider.markAsRead(actualIndex);

                                  _openMessage(context, message);
                                },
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

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inbox_outlined,
              size: 70,
              color: AppColors.primary(context).withOpacity(0.35),
            ),

            const SizedBox(height: 18),

            Text(
              "No messages",
              style: TextStyle(
                color: AppColors.textPrimary(context),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "You're all caught up.",
              style: TextStyle(
                color: AppColors.textSecondary(context),
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // OPEN MESSAGE
  // ============================================================

  void _openMessage(BuildContext context, Map<String, dynamic> message) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface(context),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message["title"]?.toString() ?? "Message",
                  style: TextStyle(
                    color: AppColors.black(context),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  message["subtitle"]?.toString() ?? "",
                  style: TextStyle(
                    color: AppColors.grey(context),
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 16),

                Text(
                  message["description"]?.toString() ?? "",
                  style: TextStyle(
                    color: AppColors.black(context),
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary(context),
                      foregroundColor: Colors.white,
                    ),
                    child: const Text("Close"),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
