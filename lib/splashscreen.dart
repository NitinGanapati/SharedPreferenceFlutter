import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sharedprefone/main.dart';
import 'package:sharedprefone/sharedp.dart';

class Splashscreen extends StatefulWidget{
  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  var loggedIn = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

   whereToGo();

  }
  @override
  Widget build(BuildContext context) {

    return Scaffold(
          body: Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.black,
            child: Center(
              child: Text(
                "Splash Screen",
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
          ),

    );
  }

  Future<void> whereToGo() async {


    var sharedPref = await SharedPreferences.getInstance();
    var abc = sharedPref.getBool("Splashscreen.loggedIn");
    if(abc == true)
{     Timer(Duration(seconds: 5),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>MyHomePage(title: "Nitin")));
    });
  }
  else{
      Timer(Duration(seconds: 5),(){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Sharedp()));
      });
  }
  }
}