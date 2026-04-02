import 'package:flutter/material.dart';

class ProjectCardComponent extends StatelessWidget {
  String nameProject;
  String descProject;
  String urlImage;

  TextStyle myTextStyle = TextStyle(color:Colors.white);
  
  TextStyle myTitleStyle = TextStyle(color:Colors.white, fontSize: 25);
  
  ProjectCardComponent({super.key, required this.nameProject, required this.descProject, required this.urlImage});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:EdgeInsets.only(bottom:50),

      color:Color(0xFF3DBCD9),    
      
      width:500,
      height:150,
      

      child: Row(
        
        children: [
          Image.asset(urlImage, width:100, height:100),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children:[
              Text(nameProject, style:myTitleStyle),
              Text(descProject, style:myTextStyle)
            ]
          )
        ],)
    );
  }
}

