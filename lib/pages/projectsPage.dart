import '../components/appBarComponent.dart';
import '../components/footerComponent.dart';

import '../components/projectCardComponent.dart';

import 'package:flutter/material.dart';

List<String>urlImageProjects = ['assets/java.png', 'assets/bank.png'];


class ProjectsPage extends StatefulWidget {
  const ProjectsPage({super.key});

  @override
  State<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends State<ProjectsPage> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: appBarComponent(context),
      body:Column(
        children: [
          Center(
            child:Text('Meus projetos', style:TextStyle(fontSize: 35))
          ),
          Center(child: Icon(Icons.laptop, size: 50,),),
          ProjectCardComponent(nameProject: "Bank", descProject: "Projeto de um aplicativo de banco", urlImage: urlImageProjects[1]),
          ProjectCardComponent(nameProject: "Cofee Shop", descProject: "Projeto de um ecommerce para uma cafeteria", urlImage: urlImageProjects[0]),

        ],
      ),

      bottomNavigationBar: footerComponent,
    );
  }
}