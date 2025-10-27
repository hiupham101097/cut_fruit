import 'package:flutter/material.dart';
import 'package:mini_game/view/ninja_fruit/fruit_view.dart';

class HomeLayout extends StatefulWidget {
  final Size? screenSize;
  final Size? worldSize;

  const HomeLayout({Key? key, this.screenSize, this.worldSize})
      : super(key: key);

  @override
  State<StatefulWidget> createState() => HomeLayoutState(screenSize, worldSize);
}

class HomeLayoutState extends State<HomeLayout> {
  HomeLayoutState(this.screenSize, this.worldSize);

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
                child: const Text('START GAME')),
          ),
        )
      ],
    ));
  }
}
