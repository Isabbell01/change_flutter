import 'package:challenge_flutter/components/player_card.dart';
import 'package:challenge_flutter/data/players_info.dart';
import 'package:challenge_flutter/screens/details.dart';
import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {


void _navigateToDetailScreen(BuildContext context, Map<String, dynamic> player) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PlayerDetailScreen(
          image: player['image'],
          name: player['name'],
          description: player['description'],
        ),
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       body: Container(
      //backgroundColor: const Color.fromARGB(255, 251, 218, 250),
      decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromARGB(255, 255, 185, 240), Color.fromARGB(172, 248, 82, 140)],
            begin: Alignment(0.8, -1),
            end: Alignment(-0.8, 1),
          ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.only(top: 20, left: 24, right: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    'assets/logo.png', 
                    width: 100,
                    height: 60,
                    fit: BoxFit.contain,
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.settings, 
                      color: Color.fromARGB(255, 8, 8, 8),
                      size: 30,
                    ),
                    onPressed: () {
                    },
                  ),
                ],
              ),
            ),
            
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical:10),
                itemCount: players.length,
                itemBuilder: (context, index) {
                  final player = players[index];
                  return PlayerCard(
                    rowHeight: 300,
                    image: player['image'],
                    speed: player['speed'],
                    health: player['health'],
                    name: player['name'], 
                    description: player['description'],
                    onSeeDetails: () => _navigateToDetailScreen(context, player),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}