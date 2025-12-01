import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import "routes/auth_routes.dart";
import 'themes/primary_theme.dart';
import 'authentication/auth_states.dart';
import 'package:firebase_app_check/firebase_app_check.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  Auth().authStateChanges.listen((User? user){router.refresh();});
  await FirebaseAppCheck.instance.activate(
    androidProvider: AndroidProvider.debug,
    appleProvider: AppleProvider.appAttest,
  );
  //FirebaseAuth.instance.authStateChanges().listen((User? user){router.refresh();});
  
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'URBANFLOW';
    return MaterialApp.router(
      title: appTitle,
      theme: PrimaryTheme().theme,
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}
