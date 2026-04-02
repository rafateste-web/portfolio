import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';


import '../components/appBarComponent.dart';
import '../components/footerComponent.dart';


final Uri _url = Uri.parse('https://flutter.dev');

Future<void> openUrl(String url) async {
  final Uri uri = Uri.parse(url);
  if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
    throw Exception('Não foi possível abrir $url');
  }
}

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

          Text('Siga-me nas redes sociais!'),

          TextButton(onPressed: (){openUrl("https://github.com/rafaelsebastiao?tab=repositories");}, child: Text("Github")),

          TextButton(onPressed: (){openUrl("https://www.linkedin.com/in/rafael-sebasti%C3%A3o-24156a287/");}, child: Text("Linkedin")),

          TextButton(onPressed: (){openUrl("https://www.linkedin.com/in/rafael-sebasti%C3%A3o-24156a287/");}, child: Text("Instagram"))
          
        ],
      ),

      bottomNavigationBar: footerComponent,
    );
  }
}