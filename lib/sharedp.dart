import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'main.dart';

class Sharedp extends StatelessWidget {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text("Shared Preferences"),
          centerTitle: true,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 13.0),
              child: TextField(
                controller: emailController,
                decoration: InputDecoration(
                  label: Text("Email"),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(23)
                  )
                )
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 11.0),
              child: TextField(
                controller: passwordController,
                decoration: InputDecoration(
                  label: Text("Password"),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(23)
                  )
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: () async {
                var email = emailController.text;
                var password = passwordController.text;
                SharedPreferences sp = await SharedPreferences.getInstance();
                sp.setBool("Splashscreen.loggedIn", true);

                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>MyHomePage(title: "Nitin")));
              }, child: Text("Login")),
            )
          ],
        ),
    );
  }
  
}