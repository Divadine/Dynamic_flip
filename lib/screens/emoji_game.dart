import 'package:flutter/material.dart';
import 'dart:math';
//import 'screens/home_page.dart';

class EmojiGame extends StatefulWidget {
  final int gridSize;
  const EmojiGame({super.key, required this.gridSize});

  @override
  State<EmojiGame> createState() => _EmojiGameState();


}

class _EmojiGameState extends State<EmojiGame> {

  late int gridCount;
  int tapCount = 0;
  int matchNeed = 2;

  double boardSize = 320;
  double emojiSize = 24;

  bool busy = false;

  final List<String> baseFruits =   [  "🍎","🍌","🍇","🍒","🍉","🥝","🍍","🥭",
  "🍑","🍓","🥥","🍋","🍈","🍏","🍊"
  ];

  List<String> fruits = [];
  List<bool> itsFlipped = [];
  List<bool> itsMatched =[];
  List<int> selectedIndexes = [];

  @override
  void initState(){
    super.initState();
    startGame();
  }

  void structureDesignBoard() {
    gridCount = widget.gridSize;

    boardSize = gridCount <= 4 ? 320:360;

    matchNeed = gridCount >=5 ? 3 :2;
    emojiSize = boardSize/(gridCount*3.2);
  }

  void startGame(){
    structureDesignBoard();

    int totalBoxes = gridCount * gridCount;
    bool needEmpty = totalBoxes % matchNeed != 0;

    if(needEmpty){
      totalBoxes -= 1;
    }

    int uniqueCount = totalBoxes ~/ matchNeed;

    List<String> chosen = baseFruits.take(uniqueCount).toList();

    fruits=[];

    for(var dup in chosen){
      for(int i=0;i<matchNeed;i++){
        fruits.add(dup);
      }
    }
    if(needEmpty) fruits.add('');
    fruits.shuffle(Random());

    itsFlipped = List.filled(fruits.length, false);
    itsMatched = List.filled(fruits.length, false);

    selectedIndexes.clear();
    tapCount = 0;
    setState(() {

    });
  }

  void onTapBox(int index){

    if(busy) return;
    if(fruits[index] == "") return;
    if(itsMatched[index]) return;
    if(itsFlipped[index]) return;

    setState(() {
      itsFlipped[index] = true;
      selectedIndexes.add(index);
      tapCount++;
    });

    if(selectedIndexes.length == matchNeed){
      busy = true;

      Future.delayed(const Duration(milliseconds: 300), () {
        bool allSame = selectedIndexes.every((i) => fruits[i] == fruits[selectedIndexes.first],);

        if(allSame){
          for(var i in selectedIndexes){
            itsMatched[i] = true;
          }
        }else{
          for (var i in selectedIndexes){
            itsFlipped[i] = false;
          }
        }

        selectedIndexes.clear();
        busy = false;

        if(itsMatched.where((e) => e).length == fruits.where((f) => f != "").length) {
          Future.delayed(const Duration(milliseconds: 300), showWinDialog);
        }

        setState(() {

        });

      });
    }






  }

  void showWinDialog() {
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => AlertDialog(
          //backgroundColor: Colors.lightBlue,
          title: const Text('Level completed'),
          content: Text('Total taps : $tapCount'),
          actions: [
            TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  startGame();
                },
                child: const Text("Try again")
            ),

            TextButton
              (onPressed: (){
                Navigator.pop(context);
                Navigator.pop(context);
            },
                child: const Text('Home')
            ),


          ],
        ),
    );

  }



  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlue,
        centerTitle: true,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('${gridCount} * ${gridCount}', style: const TextStyle(color: Colors.white),),


            const Text(" Emoji Flip", style: TextStyle(color: Colors.white),),


            Text('Taps : $tapCount', style: TextStyle(color: Colors.white),),
          ],
        ),
      ),


      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Colors.lightBlue,Colors.white],),
        ),

        child: Column(
          children: [
            const SizedBox(height: 20,),

            Center(
              child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(elevation: 8, padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                  backgroundColor: matchNeed == 2 ? Colors.blue:Colors.orange,
                  shape: const StadiumBorder(),
                  ),
                  child: Text(matchNeed == 2 ? "Match 2 pairs" : "Match 3 pairs", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.white),)
              ),




            ),

            const SizedBox(height: 25,),


            Center(
              child: SizedBox(
                height: boardSize,
                width: boardSize,

                child: GridView.builder(
                    itemCount: fruits.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: gridCount,crossAxisSpacing: 6,mainAxisSpacing: 6),

                    itemBuilder: (context,index){
                      return GestureDetector(
                        onTap:() => onTapBox(index),

                        child: AnimatedContainer(duration: const Duration(milliseconds: 300), decoration: BoxDecoration(color: itsMatched[index] ? Colors.green:Colors.white, border: Border.all(color: Colors.black),borderRadius: BorderRadius.circular(10)),
                          child: Center(
                            child: Text(
                              fruits[index] == "" ? " ": itsFlipped[index] || itsMatched[index] ? fruits[index]: ' ', style: TextStyle(fontSize: emojiSize),
                            ),
                          ),
                        ),
                      );
                    }),
              ),
            ),


          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.lightBlue,

          onPressed: startGame,
          child: const Icon(Icons.refresh, color: Colors.white,),

      ),
      //floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}