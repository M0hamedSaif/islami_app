import 'package:flutter/material.dart';
import 'package:islami_app/core/app_routes.dart';
import 'package:islami_app/core/app_theme.dart';
import 'package:islami_app/screens/hadeeth_details/hadeeth_details_screen.dart';
import 'package:islami_app/screens/home/home_screen.dart';

import 'package:islami_app/screens/intro/intro_screen.dart';
import 'package:islami_app/screens/splash/splash_screen.dart';
import 'package:islami_app/screens/sura_details/sura_details_screen.dart';
import 'package:provider/provider.dart';

import 'providers/most_recent_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  MostRecentProvider provider = MostRecentProvider();
  await provider.loadRecent();

  runApp(
    ChangeNotifierProvider(
      create: (context) => provider,
      child: const MyApp(),
    ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Islami_App',
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splashRouteName,
      routes: {
        AppRoutes.splashRouteName:(context) => SplashScreen(),
        AppRoutes.introRouteName: (context) => const IntroScreen(),
        AppRoutes.homeRouteName:(context) => HomeScreen(),
        AppRoutes.suraDetailsRouteName:(context) => SuraDetailsScreen(),
        AppRoutes.hadeethDetailsRouteName:(context) => HadeethDetailsScreen(),
      },
      darkTheme: AppTheme.darkTheme,
      themeMode: .dark,

    );
  }
}

