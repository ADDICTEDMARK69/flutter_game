import 'package:flutter/material.dart';

import '../models/users.dart';

class SharedData{

 static bool gameStart=false;


//datas player
  static List<String> charName=["Grunt","Sharpshooter","Swordsman","Magician","Tank"];
  static List<int> charHealth=[200,150,250,100,500];
  static List<int> charStamina=[90,250,150,300,100];
  static List<int> charPhysicalDmg=[40,80,60,20,30];
  static List<int> charMagicalDmg=[10,20,25,50,0];
  static List<int> charSpd=[30,40,40,30,10];
  static List<String> charImg=
  [
    "",
    "",
    "",
    "",
    ""
    ];
  static List<int> charUltDmg=[200,250,230,350,150];

    //datas enemy

    //datas player
  static List<String> enemyName=["e1","e2","e3","e4","e5"];
  static List<int> enemyHealth=[200,150,250,100,500];
  static List<int> enemyStamina=[90,250,150,300,100];
  static List<int> enemyPhysicalDmg=[40,80,60,20,30];
  static List<int> enemyMagicalDmg=[10,20,25,50,0];
  static List<int> enemySpd=[30,40,40,30,10];
  static List<String> enemyImg=
  [
    "",
    "",
    "",
    "",
    ""
  ];
  static List<int> enemyUltDmg=[200,250,230,350,150];

   //in game battle stats-------------------

   
   //player stats  
   
   static List<WeaponCredentials> allWeapons=[];

   static String cName="";
   static int cStamina=0;
   static int cHealth=0;
   static int cphysicalDmg=0;
   static int cmagicDmg=0;
   static int cSpd=0;
   static String cImg="";
   static int cultDmg=0;

   //enemy stats

   static String eName="";
   static int eStamina=0;
   static int eHealth=0;
   static int ephysicalDmg=0;
   static int emagicDmg=0;
   static int eSpd=0;
   static String eImg="";
   static int eultDmg=0;

//engage



}

