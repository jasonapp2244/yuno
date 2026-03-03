import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yuno/app.dart';
import 'package:yuno/provider/provider_setup.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );

  runApp(
    MultiProvider(
      providers: providers,
      child: const MyApp(),
    ),
  );
}
