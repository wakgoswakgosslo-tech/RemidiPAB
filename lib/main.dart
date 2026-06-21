
import 'package:flutter/material.dart';

import 'pages/splash_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/welcome_page.dart';
import 'pages/home_page.dart';

void main() {

  runApp(

    const MyApp(),

  );

}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      initialRoute: '/',

      routes: {

        '/': (context)

            => const SplashPage(),

        '/login': (context)

            => LoginPage(),

        '/register': (context)

            => RegisterPage(),

        '/welcome': (context)

            => const WelcomePage(),

        '/home': (context)

            => const HomePage(),

      },

    );

  }

}