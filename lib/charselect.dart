import 'package:flutter/material.dart';
import 'modules/globals.dart';
import 'models/users.dart'; 
import 'dart:math';

class charselectPage extends StatefulWidget{

  const charselectPage({super.key});

  @override
  State<charselectPage> createState()=>charselectAct();

}

class charselectAct extends State<charselectPage>{

     final random = Random();

//functions

//actual char card layout

Widget styleChar(String charName, int charHealth, int charStamina, int indexchar ){

  return AnimatedSwitcher(
    duration: Duration(milliseconds: 300),
    child:SharedData.gameStart == true ? 
    const SizedBox.shrink()
    :
    Container(
      width: SharedData.gameStart == true ? 0 : 400,
    height: 100,
     margin: EdgeInsets.symmetric(vertical: 5),
    color: const Color.fromARGB(255, 153, 171, 185),
    alignment: Alignment.center,
    child:Row(
      spacing: 60,
      children: [

        CircleAvatar(
          radius: SharedData.gameStart == true ? 0 : 40,
          // backgroundImage: NetworkImage(image),
          backgroundColor: Colors.grey[300],
        ),

         SharedData.gameStart == true ? Column() : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 10,
          children: [
            Text(charName),
            Text("Health: "+charHealth.toString()),
            Text("Stamina: "+charStamina.toString()),
            
           
            
          ],
        ),

        MaterialButton(onPressed: (){
          setState(() {
            // SharedData.gameStart = true;
            Navigator.pushNamed(context, "/battlefield");

            //get character's selected data

         

           SharedData.cName = SharedData.charName[indexchar];
           SharedData.cStamina = SharedData.charStamina[indexchar];
           SharedData.cHealth = SharedData.charHealth[indexchar];
           SharedData.cphysicalDmg = SharedData.charPhysicalDmg[indexchar];
           SharedData.cmagicDmg = SharedData.charMagicalDmg[indexchar];
           SharedData.cSpd = SharedData.charSpd[indexchar];
           SharedData.cImg = SharedData.charImg[indexchar];
           SharedData.cultDmg = SharedData.charUltDmg[indexchar];

           //random slect enemy

           int ranSelect = random.nextInt(5); 

           
           SharedData.eName = SharedData.enemyName[ranSelect];
           SharedData.eStamina = SharedData.enemyStamina[ranSelect];
           SharedData.eHealth = SharedData.enemyHealth[ranSelect];
           SharedData.ephysicalDmg = SharedData.enemyPhysicalDmg[ranSelect];
           SharedData.emagicDmg = SharedData.enemyMagicalDmg[ranSelect];
           SharedData.eSpd = SharedData.enemySpd[ranSelect];
           SharedData.eImg = SharedData.enemyImg[ranSelect];
           SharedData.eultDmg = SharedData.enemyUltDmg[ranSelect];

          });
        },
            color: const Color.fromARGB(255, 18, 201, 201),
            minWidth: SharedData.gameStart == true ? 0 : 100,
            child: Text("Deploy"),
            ),

    ],
    ),

    
    )

  );
}

//create char card per row
createRowChar(){

  return Column(

    children: [
      for(int i=0; i<SharedData.charName.length;i++)
      styleChar(
        SharedData.charName[i],
        SharedData.charHealth[i],
        SharedData.charStamina[i],
        i
        )
    ],
  );
}

//battle now


  battleStart(){
  print("finish animation");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text("Character",style: TextStyle(
          color: Colors.black26,
          fontSize: 30,
          fontWeight: FontWeight.bold,
        ),
        ),

        backgroundColor: Colors.amber,

        actions: [
         Row(
          spacing: 10,
          children: [
             Column(
          spacing: 0,
          children: [
            IconButton(onPressed: (){}, icon: Icon(Icons.settings)),
              Text("Settings",style: TextStyle(fontSize: 10))
          ],
        ),

         Column(
          spacing: 0,
          children: [
            IconButton(onPressed: (){}, icon: Icon(Icons.book)),
              Text("Guide",style: TextStyle(fontSize: 10))
          ],
        )
          ],

          )
       
        ],
      
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 10,
          children: [
            
            //charcter card

            createRowChar()


          ],
        ),
      ),
    );
  }
}