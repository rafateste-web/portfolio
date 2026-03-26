import 'package:flutter/material.dart';

import '../components/appBarComponent.dart';
import '../components/footerComponent.dart';

const String avatarImageUrl = 'https://avatars.githubusercontent.com/u/92762324?v=4';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:appBarComponent,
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
              Text("Bem vindo!")
               ]
              ,)
            
            ) ,)
        ],        
      ),
      
      bottomNavigationBar: footerComponent,
    );
  }
}