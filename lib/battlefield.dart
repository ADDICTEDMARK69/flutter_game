import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_application_game/modules/globals.dart';

class battlefieldPage extends StatefulWidget{

  const battlefieldPage({super.key});

  @override
  State<battlefieldPage> createState()=>battlefieldAct();
}


class battlefieldAct extends State<battlefieldPage>{

//battle note

String battleNote = "Go Take an Action";
String turnBy="player";

//modal actions


void actionsModal(BuildContext context,String actionType){

String actionNote = actionType.toUpperCase();

 showModalBottomSheet(
    context: context,
    isScrollControlled: true,
      builder: (BuildContext context) {
        return Padding(padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          top: 20,
          left: 20,
          right: 20,
        ),
       child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
     Text(actionNote,style: TextStyle(fontSize: 20),),
  if (actionType == "engage") engageFunc(),
  if (actionType == "cast") castFunc(),
  if (actionType == "defend") defendFunc(),
  if (actionType == "risk") riskFunc(),
        ],
        
       ),
        );
      }
 );


 
}

//engage function-------------

 Widget engageFunc(){

  List<String> atkType=["Light Attack","Medium Attack","Heavy Attack"];

 return Row(
   spacing: 20,
   children: [
    
    for(int i=0; i< atkType.length; i++)
      MaterialButton(onPressed: (){
        engageExecute(atkType[i].toLowerCase());
        Navigator.pop(context); 
        },
      color: Colors.blue,
      disabledColor: Colors.greenAccent,
      minWidth: 100,
      child: Text(atkType[i]),
      ),
      

       MaterialButton(onPressed: (){},
      color: Colors.red,
      minWidth: 100,
      child: Text("hold"),
      ),

       MaterialButton(onPressed: (){},
      color: Colors.red,
      minWidth: 100,
      child: Text("hold"),
      )
      ],
    );
}

//execute engage

engageExecute(String attackType){

  int EngageBaseDmg = 0;
  int staminaChange = 0;
  int speedChange = 0;

  switch(attackType){

    case "light attack":

    EngageBaseDmg = turnBy =="player" ? SharedData.cphysicalDmg - 15 : SharedData.ephysicalDmg - 20;
    staminaChange = 15;
    speedChange = 3;


    case "medium attack":

    
     EngageBaseDmg = turnBy =="player" ? SharedData.cphysicalDmg - 10 :  SharedData.ephysicalDmg - 10;
    staminaChange = 10;
     speedChange = 0;

    case "heavy attack":

     EngageBaseDmg = SharedData.cphysicalDmg;
    staminaChange = -15;
     speedChange = -5;

    default:

    print("error attack");
  }

  //give final damage

  computeStatChanges(EngageBaseDmg,staminaChange,speedChange);
  
}

//cast function-------------------------

 Widget castFunc(){

  List<String> castType=["Burst","Heal","Buff"];

  return Row(
   spacing: 20,
   children: [

    for (int i =0; i<castType.length; i++)
      MaterialButton(onPressed: (){},
      color: Colors.blue,
      minWidth: 100,
      child: Text(castType[i]),
      ),
     
      
       MaterialButton(onPressed: (){},
      color: Colors.red,
      minWidth: 100,
      child: Text("hold"),
      ),
      
       MaterialButton(onPressed: (){},
      color: Colors.red,
      minWidth: 100,
      child: Text("hold"),
      ),
      
      ],
    );
}


//defend function------------------

 Widget defendFunc(){

  List<String> defType=["block","counterattack","dodge"];

return Row(
   spacing: 20,
   children: [
    
      for(int i=0; i<defType.length; i++)
      MaterialButton(onPressed: (){},
      color: Colors.blue,
      minWidth: 100,
      child: Text(defType[i]),
      )
      
      ],
    );
}


//risk function---------------

 Widget riskFunc(){

List<String> riskType=["escape","rejuvenate","absorb","prepare"];

return Row(
   spacing: 20,
   children: [

    for(int i = 0; i <  riskType.length; i++)
      MaterialButton(onPressed: (){},
      color: Colors.blue,
      minWidth: 100,
      child: Text(riskType[i]),
      )
      
      ],
    );

}


//Compute action stats

computeStatChanges(int EngageBaseDmg,int staminaChange,int speedChange)async{

//disable any buttons

//compute the action-------------

    switch(turnBy){

  //compute player's action
      case "player":

    setState(() {

    //if the player lands a successful attack
     battleNote = "Successful Attack. DMG: ${EngageBaseDmg}";
    SharedData.eHealth -= EngageBaseDmg;
    SharedData.cStamina += staminaChange;
    SharedData.cSpd += speedChange;
    
    });
    //await 5 seconds to change turns
    await Future.delayed(const Duration(seconds: 5));
    //note of enemy's turn
    setState(() {
       battleNote = "Enemy's turn";
    });
   
    break;

    //compute enemy's action
    case "enemy":

      await Future.delayed(const Duration(seconds: 3));

    setState(() {

      battleNote = "Enemy's Successful Attack. DMG: ${EngageBaseDmg}";
      SharedData.cHealth -= EngageBaseDmg;
    SharedData.eStamina += staminaChange;
    SharedData.eSpd += speedChange;
    
    });

    break;

    default:
    "";

    }
    



if(turnBy == "player"){

  await Future.delayed(const Duration(seconds: 5));
  //enemy's attack turn 
    turnBy = "enemy";
   enemyActionFunc();
    }

  setState(() {
        turnBy = "player";
        battleNote = "Go Take an Action";

  });

}

//enemy action func----

enemyActionFunc(){

//if the enemy is defeated
  if(SharedData.eHealth <= 0){

     ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text("Enemy Defeated")),
  );
   Navigator.pushNamed(context, "/characterselect");
  return;
  }

  String enemyDecision = "";  

//deciding action
  final rngActionType = Random();
  List<String> ActionType=[
    "engage",
    "cast",
    "defend",
    "risk"
  ];

  enemyDecision = ActionType[rngActionType.nextInt(ActionType.length)];

//enemy's final decision

// if(enemyDecision == "engage"){

  String enemyEngage="";

    List<String> EngageType=[
   "light attack",
   "medium attack",
   "heavy attack"
   ];

  enemyEngage = EngageType[rngActionType.nextInt(EngageType.length)];
  engageExecute(enemyEngage);

// }
// else if(enemyDecision == "cast"){

// }
// else if(enemyDecision == "defend"){

// }

// else if(enemyDecision == "risk"){

// }


}

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text("Battle",style: TextStyle(
          color: Colors.black26,
          fontSize: 30,
          fontWeight: FontWeight.bold
        ),
        ),

           backgroundColor: Colors.amber,
        
      actions:[
        
      ]
      ),

      body: Center(

        child: Column(
          spacing:10,
          children: [
          //enemy's container
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            
          children: [
            
          Container(
            alignment: Alignment.center,
              margin: EdgeInsets.symmetric(vertical: 80,horizontal: 20),
            width: 400,
            // height: 100,
            color: Colors.blue,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

              Text(SharedData.eName,style: TextStyle(fontSize: 20),),
              Text("Health: "+ SharedData.eHealth.toString(),style: TextStyle(fontSize: 20),),
               Text("Stamina: "+ SharedData.eStamina.toString(),style: TextStyle(fontSize: 20),),
               
              ],
            ),
            
          ),
           CircleAvatar(
           radius: 50,
           backgroundImage: NetworkImage(SharedData.eImg),
           backgroundColor: Colors.grey[300],
           ),

          ],
          
          ),

          //text container

          
          Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      margin: EdgeInsets.only(top: 20),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(8),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          battleNote,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ),
  
//player container

        Row(
            mainAxisAlignment: MainAxisAlignment.start,
            spacing: 10,
          children: [

              CircleAvatar(
           radius: 50,
           backgroundImage: NetworkImage(SharedData.eImg),
           backgroundColor: Colors.grey[300],
           ),
          Container(
            alignment: Alignment.center,
              margin: EdgeInsets.symmetric(vertical: 80,horizontal: 20),
            width: 400,
            // height: 100,
            color: Colors.blue,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

              Text(SharedData.cName,style: TextStyle(fontSize: 20),),
              Text("Health: "+ SharedData.cHealth.toString(),style: TextStyle(fontSize: 20),),
               Text("Stamina: "+ SharedData.cStamina.toString(),style: TextStyle(fontSize: 20),),
               
               
              ],
            ),
            
          ),


          //action buttons
          Text("What do you want to do?"),
          MaterialButton(onPressed: (){actionsModal(context,"engage");},
          color: const Color.fromARGB(255, 18, 201, 201),
          child: Text("Engage"),
          ),
           MaterialButton(onPressed: (){actionsModal(context,"cast");},
          color: const Color.fromARGB(255, 18, 201, 201),
          child: Text("Cast"),
          ),
           MaterialButton(onPressed: (){actionsModal(context,"defend");},
          color: const Color.fromARGB(255, 18, 201, 201),
          child: Text("Defend"),
          ),
           MaterialButton(onPressed: (){actionsModal(context,"risk");},
          color: const Color.fromARGB(255, 18, 201, 201),
          child: Text("Risk"),
          ),
          

          ],
          
          ), 
           
          ],

        ),
      ),
     
    );
  }
}