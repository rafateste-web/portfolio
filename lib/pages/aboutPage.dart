import 'package:flutter/material.dart';

import '../components/appBarComponent.dart';
import '../components/footerComponent.dart';

const String avatarImageUrl = 'https://avatars.githubusercontent.com/u/92762324?v=4';


class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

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
              Text("Sobre", style:TextStyle(fontSize:35, fontWeight: FontWeight(700))),
              Text('$spaces\tMeu nome é Rafael Sebastião, tenho 20 anos e gosto muito de', 
              ),
              Text('programação!\n'),

              Text('$spaces$spaces$spaces\tMinha jornada acadêmica na área começou na Etec no curso de\n$spaces $spaces${spaces}Desenvolvimento de Sistemas integrado ao Ensino Médio no ano de\n$spaces$spaces$spaces 2021, onde conheci a área de TI.\n'),

              Text('\t\t\t\tEm 2027 cursei tecnólogo em Análise e Desenvolvimento de\n\t\t\t\tSistemas no Instituto Federal de Hortolândia.\n'),

              Text('$spaces${spaces}Neste mesmo ano trabalhei como Jovem aprendiz na Bosch na\n$spaces$spacesárea de Soluções digitais, comcomitante com o téncico em'),

              Text('Desenvolvimento de Sistemas no Senai\n'),

              Text('$spaces$spaces$spaces\tAtualmente estou trabalhando como Desenvolvedor Mobile Junior\n$spaces$spaces${spaces}\tna empresa Digital Horizon!')
              ]
              ,)
            
            ) ,)
        ],        
      ),
      
      bottomNavigationBar: footerComponent,
    );
  }
}