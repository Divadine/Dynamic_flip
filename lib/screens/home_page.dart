import 'package:flutter/material.dart';
import 'emoji_game.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void openGame(BuildContext context, int grid){
    Navigator.push(context, MaterialPageRoute(
      builder: (_) => EmojiGame(gridSize:grid),
    ),
    );
    
  }


   gridButton(BuildContext context, String text, int size){
    return ElevatedButton(
        onPressed: () => openGame(context,size),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.lightBlue,
          padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20)
        ),
        child: Text(text, style: const TextStyle(fontSize: 18,color: Colors.white),)
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Grid Game',style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            gridButton(context, "3 * 3", 3),
            const SizedBox(height: 20,),
            gridButton(context, "4 * 4", 4),
            const SizedBox(height: 20,),
            gridButton(context, "5 * 5", 5),
            const SizedBox(height: 20,),
            gridButton(context, "6 * 6", 6),



          ],
        ),
      ),
    );
  }
}