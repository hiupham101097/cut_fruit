import 'package:flutter/material.dart';
import 'package:mini_game/view/ninja_fruit/layouts/fruit_layout.dart';

// ignore: must_be_immutable
class FruitView extends StatelessWidget {
  FruitView({Key? key, this.screenSize, this.worldSize})
      : super(key: key);
  static Route route({Size? screenSize, worldSize}) {
    return MaterialPageRoute<void>(
        builder: (_) => FruitView(
              screenSize: screenSize,
              worldSize: worldSize,
            ));
  }

  final viewKey = GlobalKey<FormState>();

  Size? screenSize;
  Size? worldSize;

  @override
  Widget build(BuildContext context) {
    return  FruitLayout(
      screenSize: screenSize,
      worldSize: worldSize,
    );
  }
}
