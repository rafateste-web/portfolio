import 'package:flutter/material.dart';


class ProjectCardComponent extends StatefulWidget {

  final TextStyle myTextStyle = TextStyle(color:Colors.white, fontSize: 18 );
  final TextStyle myTitleStyle = TextStyle(color:Colors.white, fontSize: 30, fontWeight: FontWeight(700));

  ProjectCardComponent({super.key});
  
  @override
  State<ProjectCardComponent> createState() => _ProjectCardComponentState();
}



class _ProjectCardComponentState extends State<ProjectCardComponent> {
  List<String>urlImagesList = ["assets/bank.png", "assets/java.png", "assets/portfolio.png"];
  List<String>projectNamesList =["Banco", "Cofee Shop", "Portfólio Digital Horizon"];
  List<String>projectDescriptionsList = ["Projeto de um aplicativo de banco", "Projeto de um ecommerce\n para uma cafeteria", "Projeto de um portfólio pessoal\n para a empresa Digital Horizon"];

  String _currentImageUrl = "";

  String _currentProjectName = "";

  String _currentProjectDescription = "";


  @override
  void initState(){
    super.initState();

    _currentImageUrl = urlImagesList[0];
    _currentProjectName = projectNamesList[0];
    _currentProjectDescription = projectDescriptionsList[0];
    
  }

  void _changeUrlImage(){
    setState(() {
     
     for(int i = 0; i < urlImagesList.length; i++){
        if (i == urlImagesList.length - 1){
          _currentImageUrl = urlImagesList[0];
          
        }else if (_currentImageUrl == urlImagesList[i]) {
          _currentImageUrl = urlImagesList[i + 1];
          break;
        }

      }
    });
  }

  void _changeProjectName(){
    setState( () {
      for(int i = 0; i < projectNamesList.length; i++){
        if (i == projectNamesList.length - 1){
          _currentProjectName = projectNamesList[0];
          
        }else if (_currentProjectName == projectNamesList[i]) {
          _currentProjectName = projectNamesList[i + 1];
          break;
        }

      }

    });
  }


  void _changeProjectDescription(){
    setState( () {
      for(int i = 0; i < projectDescriptionsList.length; i++){
        if (i == projectDescriptionsList.length - 1){
          _currentProjectDescription = projectDescriptionsList[0];
          
        }else if (_currentProjectDescription == projectDescriptionsList[i]) {
          _currentProjectDescription = projectDescriptionsList[i + 1];
          break;
        }

      }

    });
  }

  void changeInfoProjects(){
    _changeUrlImage();
    _changeProjectName();
    _changeProjectDescription();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
      Container(
      color:Color(0xFF3DBCD9),    
      
      width: MediaQuery.of(context).size.width * 100,
      height:350,

      
    
      child: Row(
        
        children: [
          Image.asset(_currentImageUrl, width:150, height:150),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children:[
              Text(_currentProjectName, style:widget.myTitleStyle),
              Text(_currentProjectDescription, style:widget.myTextStyle),
              

            
             
            ]
          )
        ],)
    ),
     TextButton(
                child: Icon(Icons.arrow_right,size: 50,), 
                onPressed: (){
                  changeInfoProjects();
                })
    ],);
    
  }
}