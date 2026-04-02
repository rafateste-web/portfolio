import 'package:flutter/material.dart';

import '../components/appBarComponent.dart';
import '../components/footerComponent.dart';

const String avatarImageUrl = 'https://avatars.githubusercontent.com/u/92762324?v=4';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  
  static const String spaces = '\t\t\t\t\t';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:appBarComponent(context),
      body:Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(

            child: Container( 
            color:Color(0xFFF2F2F2),
            
            child:Column(
              children: [
                Container(
                  
                  width:300,
                  height:300,

                  decoration:BoxDecoration(

                  shape:BoxShape.circle,
                
                  image:DecorationImage(
                  
                  image: NetworkImage(avatarImageUrl),
                  fit:BoxFit.cover,

                  
                  
                  ),
              ),
              
              ),
              Text("Bem vindo!", style:TextStyle(fontSize:35)),
              Text('$spaces Este é um app de portfólio, onde contém informações sobre o meu perfil,\n$spaces meus projetos e contatos. Fique a vontade para explorar!\n', 
              ),
              

              
              
              

              ]
              ,)
            
            ) ,)
        ],        
      ),
      
      bottomNavigationBar: footerComponent,
    );
  }
}