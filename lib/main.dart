import 'package:flutter/material.dart';

import './pages/homePage.dart';

import './pages/aboutPage.dart';
import './pages/projectsPage.dart';
import './pages/contactsPage.dart';

void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,

        initialRoute:'/',
        routes:{
          '/': (context) => HomePage(),
          '/about' : (context) => AboutPage(),
          '/projects': (context) => ProjectsPage(),
          '/contacts':(context)=> ContactsPage()
        }

      );
  }
}