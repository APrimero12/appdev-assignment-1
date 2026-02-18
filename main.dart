import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/' : (context) => WelcomeScreen(),
        '/main' : (context) => MainInterface(),
      },
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController name = TextEditingController();

    return Scaffold(
        body: Center(
          child: Column(
            children: [
              Text('Welcome to Book Store'),
              SizedBox(height: 20,),
              TextField(
                controller: name,
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  hintText: 'Enter your name'
                ),
              ),
              SizedBox(height: 20,),
              ElevatedButton(
                  onPressed: () {
                    
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => MainInterface()));
                  },
                  child: Text('Visit'))
            ],
          ),
        ),
    );
  }
}

class MainInterface extends StatelessWidget {
  const MainInterface({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController search = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text('Book Store'),


        /// add the name in here from the Welcome Screen class
      ),
      body: Center(
        child: Column(
          children: [
            TextField(
              controller: search,
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                  icon: Icon(Icons.search),
                  labelText: 'Search here'
              ),
            ),
          ]
        ),
      ),
    );
  }
}




