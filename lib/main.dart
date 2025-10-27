import 'package:flutter/material.dart';
import 'package:mini_game/controller/type_fruit.dart';
import 'package:mini_game/view/home/home_view.dart';

void main() {
  runApp(FruitNinjaApp());
}

// ignore: use_key_in_widget_constructors
class FruitNinjaApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Fruit Ninja',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: Scaffold(
            body: Container(
                color: Colors.red,
                child: LayoutBuilder(builder: (context, constraints) {
                  Size screenSize =
                      Size(constraints.maxWidth, constraints.maxHeight);
                  Size worldSize =
                      Size(WORLD_HEIGHT * screenSize.aspectRatio, WORLD_HEIGHT);
                  return HomeView(
                    screenSize:
                        Size(constraints.maxWidth, constraints.maxHeight),
                    worldSize: worldSize,
                  );
                }))));
  }
}
