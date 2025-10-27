import 'package:flutter/material.dart';
import 'package:mini_game/view/home/layouts/home_layout.dart';

// ignore: must_be_immutable
class HomeView extends StatelessWidget {
  HomeView({Key? key, this.screenSize, this.worldSize})
      : super(key: key);
  static Route route({Size? screenSize, worldSize}) {
    return MaterialPageRoute<void>(
        builder: (_) => HomeView(
              screenSize: screenSize,
              worldSize: worldSize,
            ));
  }

  final viewKey = GlobalKey<FormState>();

  Size? screenSize;
  Size? worldSize;

  @override
  Widget build(BuildContext context) {
    return  HomeLayout(
      screenSize: screenSize,
      worldSize: worldSize,
    );
  }
}
