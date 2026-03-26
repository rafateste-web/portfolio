import 'package:flutter/material.dart';


TextStyle myTextStyle = TextStyle(color:Colors.white);


final AppBar appBarComponent = AppBar(
  backgroundColor: Color(0xFF157EBF),
  
  title:Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children:[
      Icon(Icons.home, color:Colors.white),
      Text('Sobre', 

      style:myTextStyle
        ),
      
      Text('Projetos', style:myTextStyle),
      
      Text('Contato', style:myTextStyle)
      
    ]
  )
  
);