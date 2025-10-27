import 'package:flutter/material.dart';
import 'package:mini_game/view/ninja_fruit/fruit_view.dart';

class GameOverLayout extends StatefulWidget {
  final Size? screenSize;
  final Size? worldSize;

  const GameOverLayout({Key? key, this.screenSize, this.worldSize})
      : super(key: key);

  @override
  State<StatefulWidget> createState() =>
      GameOverLayoutState(screenSize, worldSize);
}

class GameOverLayoutState extends State<GameOverLayout> {
  GameOverLayoutState(this.screenSize, this.worldSize);

  final Size? screenSize;
  final Size? worldSize;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
      children: <Widget>[
        Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/ninja.png"),
              fit: BoxFit.fill,
            ),
          ),
        ),
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                child: Image.asset(
                  "assets/noc4.png",
                ),
              ),
              const SizedBox(
                child: Text(
                  "GAME OVER",
                  style: TextStyle(
                      color: Colors.red,
                      fontSize: 35,
                      backgroundColor: Colors.white,
                      fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
          padding: const EdgeInsets.only(top: 100),
          child: Center(
            child: ElevatedButton(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(const Color.fromARGB(255, 223, 42, 42))
              ),
                onPressed: () {
                  Navigator.of(context, rootNavigator: true).pushReplacement(
                    MaterialPageRoute(
                        builder: (context) => FruitView(
                              screenSize: screenSize,
                              worldSize: worldSize,
                            )),
                  );
                },
                child: const Text('RESTART GAME')),
          ),
        )
            ],
          ),
        )
      ],
    ));
  }
}
