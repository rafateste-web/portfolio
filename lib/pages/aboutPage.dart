import 'package:flutter/material.dart';

import '../components/appBarComponent.dart';
import '../components/footerComponent.dart';



class AboutPage extends StatelessWidget {
  const AboutPage({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarComponent(context),
      body:Column(
        children: [
          Center(
            child:Text('Sobre', style:TextStyle(fontSize: 35))
          ),
        ],
      ),

      bottomNavigationBar: footerComponent,
    );
  }
}