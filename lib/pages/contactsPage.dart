import 'package:flutter/material.dart';

import '../components/appBarComponent.dart';
import '../components/footerComponent.dart';



class ContactsPage extends StatelessWidget {
  const ContactsPage({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarComponent(context),
      body:Column(
        children: [
          Center(
            child:Text('Contato', style:TextStyle(fontSize: 35))
          ),
          Center(
            child: Icon(Icons.contacts, size:50),
          ),

          Text('Siga-me nas redes sociais!')
        ],
      ),

      bottomNavigationBar: footerComponent,
    );
  }
}