import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ultimate_kick_ahmedlb/config/router/app_router.dart';
import 'package:ultimate_kick_ahmedlb/preferences/user_preferences.dart';
import 'package:ultimate_kick_ahmedlb/provider/user_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await UserPreferences().iniPrefs();
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => UserProvider())],
      child: MaterialApp.router(
        title: 'Ultimate Kick AhmedLB',
        routerConfig: appRouter,
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: Color(0xFF1E1E1E),
        ),
      ),
    );
  }
}
