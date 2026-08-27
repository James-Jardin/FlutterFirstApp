import 'package:flutter/material.dart';

void main() => runApp(MYApp());

 class MYApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FirstScreen(),
    );
  }
 }

class FirstScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      home: Scaffold(

        appBar: AppBar(title: Text('My First App')),

        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.star, size: 50),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(Icons.thumb_up, size: 50),
                  Icon(Icons.thumb_down, size: 50),
                ],
              ),
              SizedBox(height: 10),
              Text('Hello flutter',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                color: const Color.fromARGB(255, 35, 175, 17),
                fontSize: 20,
                decoration: TextDecoration.underline,
                letterSpacing: 1.2,
              ),
              
              ),
              SizedBox(height: 20),
              ElevatedButton(onPressed: () {
                Navigator.push(
                  context,
                   MaterialPageRoute(builder: (context) => SecondScreen())

                   );
              }, 
              child: Text('Go to Second Screen'),
              ),
            ],
            

            ),
          ),

        ),

    );

  }

}

class SecondScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Second Screen')),
      body: Center(
        child: ElevatedButton(onPressed:() => Navigator.pop(context),
        child: Text('Go Back')),
      ),
    );
  }
}