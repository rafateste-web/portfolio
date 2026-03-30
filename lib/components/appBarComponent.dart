import 'package:flutter/material.dart';

import '../pages/homePage.dart';
import '../pages/aboutPage.dart';
import '../pages/projectsPage.dart';
import '../pages/contactsPage.dart';



TextStyle myTextStyle = TextStyle(color:Colors.white);


AppBar appBarComponent (BuildContext context ){

  return AppBar(
  backgroundColor: Color(0xFF157EBF),
  
  title:Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children:[
      TextButton(
        child:Icon(Icons.home, color:Colors.white),
        onPressed: (){
            Navigator.pushAndRemoveUntil(
              context,  
              MaterialPageRoute(builder: (context) => HomePage() ),
              (route)=>false

            );
            
        },
      ),

      TextButton(
        onPressed: (){
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => AboutPage()),
              (route)=>false
            );
        }, 
        child: Text('Sobre', 

      style:myTextStyle
        )
      ),
      
      TextButton(
        onPressed: (){
          Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) =>ProjectsPage() ),
              (route) => false
            
            );
        },
        child:  Text('Projetos', style:myTextStyle)
      ),
     
      
      TextButton(
        onPressed:(){
          Navigator.pushAndRemoveUntil(
            context, 
            MaterialPageRoute(builder: (context) => ContactsPage()), 
            (route) => false
            );
        },
        child: Text('Contato', style:myTextStyle)
      )
      
    ]
  )
  
);

}