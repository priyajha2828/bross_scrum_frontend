
import 'package:BrossScrum/pages/Admin/goal/admin_goal.dart';
import 'package:BrossScrum/pages/Admin/inbox/inbox_screen.dart';
import 'package:BrossScrum/pages/Admin/project/admin_project.dart';
import 'package:BrossScrum/pages/Admin/team/admin_team.dart';
import 'package:BrossScrum/routes/app_route.dart';
import 'package:flutter/material.dart';


import '../pages/User/account/account_screen_page/account_screen.dart';
import '../pages/User/account/give_feedback/give_feedback_page/give_feedback.dart';
import '../pages/User/account/invite people/invite_people.dart';
import '../pages/User/account/notification_setting/do_not_disturb/do_not_disturb.dart';
import '../pages/User/account/notification_setting/notification_setting_page/notification_setting.dart';
import '../pages/User/account/settings/manage_account/manage_account_page.dart';
import '../pages/User/account/settings/settingsPage/settings.dart';
import '../pages/User/account/settings/theme/theme_page.dart';
import '../pages/User/home_screen/all_work/filter_screen/filter_screen.dart';
import '../pages/User/home_screen/all_work/search_work_screen/search_screen.dart';
import '../pages/User/home_screen/create/create_screen.dart';
import '../pages/User/home_screen/dashboard/dashboard_screen/dashboard.dart';
import '../pages/User/home_screen/dashboard/scrum/scrum_screen.dart';
import '../pages/User/home_screen/home/app/app_screen/app_screen.dart';
import '../pages/User/home_screen/home/home_screen/homeScreen.dart';
import '../pages/User/home_screen/my_open_issue/my_open_issue_screen/my_open_issue.dart';
import '../pages/User/home_screen/notifications/notifications_page.dart';
import '../pages/User/home_screen/spaces/create_space screen/create_space_screen.dart';
import '../pages/User/home_screen/spaces/spaces_screen/spaces_screen.dart';
import '../pages/User/intro/intro_page.dart';
import '../pages/auth_pages/loginpage.dart';
import '../pages/auth_pages/otp_page.dart';
import '../pages/auth_pages/recovery_page.dart';
import '../pages/auth_pages/reset_password_page.dart';
import '../pages/auth_pages/signuppage.dart';
import '../pages/organization/organization_page/create_organization/create_organization.dart';
import '../pages/organization/organization_page/organization_screen/organization_screen.dart';
import '../resources/navigation/admin_navigation_bar.dart';
import '../resources/navigation/bottom_navi_bar.dart';



class RouteGenerator {
  static Route<dynamic> generateRoutes(RouteSettings setting){
    final args = setting.arguments;
    switch(setting.name){
      case AppRoute.intro:
        return MaterialPageRoute(builder: (_) => const IntroPage());
      case AppRoute.login :
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case AppRoute.signup:
        return MaterialPageRoute(builder: (_) => const SignUpPage());
      case AppRoute.recovery:
        return MaterialPageRoute(builder: (_) => const RecoveryPage());
      case AppRoute.otp:
        return MaterialPageRoute(builder: (_)=> const OtpPage());
      case AppRoute.homescreen:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case AppRoute.accountscreen:
        return MaterialPageRoute(builder: (_) => const AccountScreen());
      case AppRoute.notificationsetting:
        return MaterialPageRoute(builder: (_) => const NotificationsPage());
      case AppRoute.donotdisturb:
        return MaterialPageRoute(builder: (_) => const DoNotDisturbPage());
      case AppRoute.setting:
        return MaterialPageRoute(builder: (_) => const SettingsPage());
      case AppRoute.theme:
        return MaterialPageRoute(builder: (_) => const ThemePage());
      case AppRoute.manageaccount:
        return MaterialPageRoute(builder: (_) => const ManageAccountPage());
      case AppRoute.invitepeople:
        return MaterialPageRoute(builder: (_) => const InviteContactPage());
      case AppRoute.feedback:
        return MaterialPageRoute(builder: (_) => const SendFeedbackPage());
      case AppRoute.notification:
        return MaterialPageRoute(builder: (_) => const NotificationsScreen());
      case AppRoute.bottonnavibar:
        return MaterialPageRoute(builder: (_) => const BottomNaviBarPage());
      case AppRoute.dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardsScreen());
      case AppRoute.spaces:
        return MaterialPageRoute(builder: (_) => const SpacesScreen() );
      case AppRoute.myopenissue:
        return MaterialPageRoute(builder: (_) => const MyOpenIssue());
      case AppRoute.appscreen:
        return MaterialPageRoute(builder: (_) => const AppScreen());
      case AppRoute.create:
        return MaterialPageRoute(builder: (_)=> const CreateScreen());
      case AppRoute.searchworkscreen:
        return MaterialPageRoute(builder: (_) => const SearchWorkScreen());
      case AppRoute.filterscreen:
        return MaterialPageRoute(builder: (_) => const FiltersScreen());
      case AppRoute.createspace:
        return MaterialPageRoute(builder: (_) => const CreateSpaceScreen());
      case AppRoute.scrumscreen:
        return MaterialPageRoute(builder: (_) => const ScrumScreen());
      case AppRoute.orgscreen:
        return MaterialPageRoute(builder: (_) => OrganizationsScreen());
      case AppRoute.createorgscreen:
        return MaterialPageRoute(builder: (_)=> CreateOrganizationScreen());
      case AppRoute.resetpasswordscreen:
        return MaterialPageRoute(builder: (_)=> ResetPasswordPage());
      case AppRoute.adminnavscreen:
        return MaterialPageRoute(builder: (_)=>AdminNavigationBar());
      case AppRoute.teamscreen:
        return MaterialPageRoute(builder: (_)=>TeamsScreen());
      case AppRoute.goalscreen:
        return MaterialPageRoute(builder: (_)=>GoalsScreen());
      case AppRoute.projectscreen:
        return MaterialPageRoute(builder: (_)=>ProjectsScreen());
      case AppRoute.inboxscreen:
        return MaterialPageRoute(builder: (_)=>InboxScreen());
        default:
          return _errorRoute();
    }
  }

  static Route<dynamic>_errorRoute(){
    return MaterialPageRoute(builder: (_) => Scaffold(
      appBar: AppBar(title: const Text("Route Error")),
      body: const Center(child: Text("page not found!")),
    )
    );
  }
}