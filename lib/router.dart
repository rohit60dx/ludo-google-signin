import 'package:flutter/material.dart';
import 'package:ludo_assignment/constants/app_routes.dart';
import 'package:ludo_assignment/views/authentication/login_screen.dart';
import 'package:ludo_assignment/views/challenge/challenge_screen.dart';
import 'package:ludo_assignment/views/connet_players/connect_players_screen.dart';
import 'package:ludo_assignment/views/connet_players/show_opponent_screen.dart';
import 'package:ludo_assignment/views/ludo/ludo_board_screen.dart';
import 'package:ludo_assignment/views/splash_page.dart';

class Router {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splashPage:
        return MaterialPageRoute(
          builder: (_) => const SplashPage(),
          settings: settings,
        );

      case AppRoutes.loginPage:
        return MaterialPageRoute(
          builder: (_) => LoginScreen(),
          settings: settings,
        );

      case AppRoutes.challengeScreen:
        return MaterialPageRoute(
          builder: (_) => const ChallengeScreen(),
          settings: settings,
        );

      case AppRoutes.connectPlayersScreen:
        final args = settings.arguments as ConnectPlayersScreen;
        return MaterialPageRoute(
          builder: (_) => ConnectPlayersScreen(entryFee: args.entryFee),
        );

      case AppRoutes.showOpponentScreen:
        final args = settings.arguments as ShowOppanentScreen;
        return MaterialPageRoute(
          builder: (_) => ShowOppanentScreen(arguments: args.arguments),
        );
case AppRoutes.ludoBoardScreen:
       final args = settings.arguments as LudoBoardScreen;
       return MaterialPageRoute(builder: (_) => LudoBoardScreen(
         gameRoomId: args.gameRoomId, 
         opponentData: args.opponentData
       ));



      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
