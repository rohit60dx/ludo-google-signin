import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:ludo_assignment/provider/ludo_provider.dart';
import 'package:provider/provider.dart'; // Import Provider Package

// Project Imports
import 'package:ludo_assignment/constants/app_colors.dart';
import 'package:ludo_assignment/constants/app_constants.dart';
import 'package:ludo_assignment/constants/app_dimensions.dart';
import 'package:ludo_assignment/constants/app_routes.dart';
import 'package:ludo_assignment/firebase_options.dart';
import 'package:ludo_assignment/helper/shared_prefs.dart';
import 'package:ludo_assignment/locator.dart';
import 'package:ludo_assignment/provider/challange_provider.dart'; // Import Challenge Provider
import 'package:ludo_assignment/provider/login_provider.dart'; // Import Login Provider
import 'package:ludo_assignment/router.dart' as router;
import 'package:ludo_assignment/services/navigation_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();




  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  await EasyLocalization.ensureInitialized();
  SharedPrefs.prefs = await SharedPreferences.getInstance();
  setUpLocator();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginProvider()),
        ChangeNotifierProvider(create: (_) => ChallangeProvider()),
        ChangeNotifierProvider(create: (_) => LudoProvider()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(AppDimensions.d430, AppDimensions.d932),
        minTextAdapt: true,
        useInheritedMediaQuery: true,
        ensureScreenSize: true,
        builder: (_, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            title: 'ludo_assignment',
            theme: ThemeData(
              bottomSheetTheme:
                  const BottomSheetThemeData(backgroundColor: Colors.black54),
              colorScheme:
                  ColorScheme.fromSeed(seedColor: AppColors.primaryColor),
              primaryColor: AppColors.primaryColor,
              primarySwatch: color,
              useMaterial3: true,
              fontFamily: AppConstants.fontFamily,
              scaffoldBackgroundColor: AppColors.whiteColor,
            ),
            onGenerateRoute: router.Router.generateRoute,
            initialRoute: AppRoutes.splashPage,
            navigatorKey: NavigationService.navigatorKey,
            builder: (context, child) {
              final bool isIpad = MediaQuery.of(context).size.width > 600;
              return GestureDetector(
                onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
                child: MediaQuery(
                  data: MediaQuery.of(context).copyWith(
                    textScaler: TextScaler.linear(isIpad ? 0.8 : 1.0),
                  ),
                  child: child!,
                ),
              );
            },
          );
        },
      ),
    );
  }
}

final MaterialColor color = MaterialColor(0xFF007BA7, <int, Color>{
  50: Color(0xFF130160),
  100: Color(0xFF130160),
  200: Color(0xFF130160),
  300: Color(0xFF130160),
  400: Color(0xFF130160),
  500: Color(0xFF130160),
  600: Color(0xFF130160),
  700: Color(0xFF130160),
  800: Color(0xFF130160),
  900: Color(0xFF130160),
});