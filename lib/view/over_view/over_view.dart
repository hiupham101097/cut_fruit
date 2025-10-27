import 'package:flutter/material.dart';
import 'package:mini_game/view/over_view/layouts/over_layout.dart';

// ignore: must_be_immutable
class GameoverView extends StatelessWidget {
  GameoverView({Key? key, this.screenSize, this.worldSize})
      : super(key: key);
  static Route route({Size? screenSize, worldSize}) {
    return MaterialPageRoute<void>(
        builder: (_) => GameoverView(
              screenSize: screenSize,
              worldSize: worldSize,
            ));
  }

  final viewKey = GlobalKey<FormState>();

  Size? screenSize;
  Size? worldSize;

  @override
  Widget build(BuildContext context) {
    return  GameOverLayout(
      screenSize: screenSize,
      worldSize: worldSize,
    );
  }
}
