
import 'package:BrossScrum/pages/auth_pages/splash_screen.dart';
import 'package:BrossScrum/providers/Admin/goal_provider/goal-provider.dart';
import 'package:BrossScrum/providers/Admin/home_provider/home_provider.dart';
import 'package:BrossScrum/providers/Admin/inbox_provider/inbox_provider.dart';
import 'package:BrossScrum/providers/Admin/project_provider/project_provider.dart';
import 'package:BrossScrum/providers/Admin/team_provider/team_provider.dart';
import 'package:BrossScrum/providers/User/account_screen_provider/account_screen/account_screen_provider.dart';
import 'package:BrossScrum/providers/User/account_screen_provider/feedback/feedback_page_provider.dart';
import 'package:BrossScrum/providers/User/account_screen_provider/invite_people/invite_people_provider.dart';
import 'package:BrossScrum/providers/User/account_screen_provider/notification_settings_provider/donotdisturb_provider/donotdisturb_provider.dart';
import 'package:BrossScrum/providers/User/account_screen_provider/notification_settings_provider/notification_setting/notification_settings_provider.dart';
import 'package:BrossScrum/providers/User/account_screen_provider/settings/manage_account/manage_account_provider.dart';
import 'package:BrossScrum/providers/User/account_screen_provider/settings/settings_provider/settings_provider.dart';
import 'package:BrossScrum/providers/User/home_screen/all_work/all_work_provider.dart';
import 'package:BrossScrum/providers/User/home_screen/app/SummaryPage/summary_page_provider.dart';
import 'package:BrossScrum/providers/User/home_screen/app/board/board_provider.dart';
import 'package:BrossScrum/providers/User/home_screen/app/calender/calender_provider.dart';
import 'package:BrossScrum/providers/User/home_screen/create(+)/create_screen_provider.dart';
import 'package:BrossScrum/providers/User/home_screen/dashboard/dashboard_screen/dashboard_provider.dart';
import 'package:BrossScrum/providers/User/home_screen/dashboard/scrum/scrum_provider.dart';
import 'package:BrossScrum/providers/User/home_screen/home_screen_provider/home_screen_provider.dart';
import 'package:BrossScrum/providers/User/home_screen/notifications/notification_provider.dart';
import 'package:BrossScrum/providers/User/home_screen/spaces/space_provider.dart';
import 'package:BrossScrum/providers/User/intro/intro_provider.dart';
import 'package:BrossScrum/providers/User/splash_provider/splash_screen_provider.dart';
import 'package:BrossScrum/providers/auth_provider/auth_provider.dart';
import 'package:BrossScrum/providers/organizations_provider/organization_provider/create_organization_provider.dart';
import 'package:BrossScrum/providers/organizations_provider/organization_provider/organization_provider.dart';
import 'package:BrossScrum/routes/route_generator.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await GoogleSignIn.instance.initialize(
    serverClientId:
    "741782268558-6j4k7icgjusklrrfcpje99v5qjevukv5.apps.googleusercontent.com",
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SplashScreenProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => IntroProvider()),
        ChangeNotifierProvider(create: (_) => HomeScreenProvider()),
        ChangeNotifierProvider(create: (_) => AccountScreenProvider()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
        ChangeNotifierProvider(create: (_) => DndProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => SendFeedbackProvider()),
        ChangeNotifierProvider(create: (_) => InviteContactProvider()),
        ChangeNotifierProvider(create: (_) => ManageAccountProvider()),
        ChangeNotifierProvider(create: (_) => NotificationsProvider()),
        ChangeNotifierProvider(create: (_) => DashboardsProvider()),
        ChangeNotifierProvider(create: (_) => SpacesProvider()),
        ChangeNotifierProvider(create: (_) => CreateProvider()),
        ChangeNotifierProvider(create: (_) => AllWorkProvider()),
        ChangeNotifierProvider(create: (_) => ScrumProvider()),
        ChangeNotifierProvider(create: (_) => SummaryPageProvider()),
        ChangeNotifierProvider(create: (_) => BoardProvider()),
        ChangeNotifierProvider(create: (_) => CalenderProvider()),
        ChangeNotifierProvider(create: (_) => OrganizationProvider()),
        ChangeNotifierProvider(create: (_) => CreateOrganizationProvider()),
        ChangeNotifierProvider(create: (_)=> AdminHomeProvider()),
        ChangeNotifierProvider(create: (_)=> GoalProvider()),
        ChangeNotifierProvider(create: (_)=> ProjectProvider()),
        ChangeNotifierProvider(create: (_)=>TeamProvider()),
        ChangeNotifierProvider(create: (_)=>InboxProvider()),
      ],
      child: const MyApp(),
    ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settingsProvider, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          themeMode: settingsProvider.themeMode,
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          home: const SplashScreen(),
          onGenerateRoute: RouteGenerator.generateRoutes,
        );
      },
    );
  }
}