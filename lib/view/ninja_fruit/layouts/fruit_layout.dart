import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:mini_game/controller/custom_fruit.dart';
import 'package:mini_game/controller/event.dart';
import 'package:mini_game/controller/type_fruit.dart';
import 'package:mini_game/controller/view_event_slice.dart';
import 'package:mini_game/controller/view_fly_fruit.dart';
import 'package:mini_game/view/over_view/layouts/over_layout.dart';

class FruitLayout extends StatefulWidget {
  final Size? screenSize;
  final Size? worldSize;

  const FruitLayout({Key? key, this.screenSize, this.worldSize})
      : super(key: key);

  @override
  State<StatefulWidget> createState() => FruitLayoutState();
}

class FruitLayoutState extends State<FruitLayout> {
  Random r = Random();

  Timer? periodicFruitLauncher;

  List<PieceOfFruit> fruit = [];

  List<SlicedFruit> slicedFruit = [];

  List<Slice> slices = [];

  int? sliceBeginMoment;
  Offset? sliceBeginPosition;
  Offset? sliceEnd;

  int sliced = 0;
  int notSliced = 0;

  @override
  void initState() {
    super.initState();

    periodicFruitLauncher =
        Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      setState(() {
        fruit.add(PieceOfFruit(
            createdMS: DateTime.now().millisecondsSinceEpoch,
            flightPath: FlightPath(
                angle: 1.0,
                angularVelocity: .3 + r.nextDouble() * 3.0,
                position: Offset(
                    2.0 + r.nextDouble() * (widget.worldSize!.width - 4.0),
                    1.0),
                velocity: Offset(
                    -1.0 + r.nextDouble() * 2.0, 7.0 + r.nextDouble() * 7.0)),
            type: FruitType.values[r.nextInt(FruitType.values.length)]));
      });
    });
  }

  @override
  void dispose() {
    if (periodicFruitLauncher != null) {
      periodicFruitLauncher!.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double ppu = widget.screenSize!.height / widget.worldSize!.height;
    List<Widget> stackItems = [];
    String? image;
    for (PieceOfFruit f in fruit) {
      image = f.type!.imageFile;
      stackItems.add(FlightPathWidget(
        key: f.key,
        flightPath: f.flightPath,
        unitSize: f.type!.unitSize,
        pixelsPerUnit: ppu,
        child: f.type!.getImageWidget(ppu),
        onOffScreen: () {
          setState(() {
            fruit.remove(f);
            notSliced++;
          });
        },
      ));
    }
    for (Slice slice in slices) {
      Offset b = Offset(slice.begin.dx * ppu,
          (widget.worldSize!.height - slice.begin.dy) * ppu);
      Offset e = Offset(
          slice.end.dx * ppu, (widget.worldSize!.height - slice.end.dy) * ppu);
      stackItems.add(Positioned.fill(
          child: SliceWidget(
        sliceBegin: b,
        sliceEnd: e,
        image: image,
        sliceFinished: () {
          setState(() {
            slices.remove(slice);
          });
        },
      )));
    }
    for (SlicedFruit sf in slicedFruit) {
      stackItems.add(FlightPathWidget(
        key: sf.key,
        flightPath: sf.flightPath,
        unitSize: sf.type!.unitSize,
        pixelsPerUnit: ppu,
        child: ClipPath(
            clipper: FruitSlicePath(sf.slice!),
            child: sf.type!.getImageWidget(ppu)),
        onOffScreen: () {
          setState(() {
            slicedFruit.remove(sf);
          });
        },
      ));
    }
    TextStyle scoreStyle = const TextStyle(
        fontSize: 32, color: Colors.white, fontWeight: FontWeight.w700);
    stackItems.add(Positioned.fill(
        child: DefaultTextStyle(
            style: scoreStyle,
            child: SafeArea(
                child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(children: [
                      const Text("Điểm"),
                      const SizedBox(
                        height: 8,
                      ),
                      Text("$sliced")
                    ]),
                    Column(children: [
                      const Text("Trượt"),
                      const SizedBox(
                        height: 8,
                      ),
                      Text("$notSliced")
                    ])
                  ],
                )
              ],
            )))));
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      child: Scaffold(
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
            Stack(
              children: stackItems,
            )
          ],
        ),
      ),
      onPanDown: (DragDownDetails details) {
        sliceBeginMoment = DateTime.now().millisecondsSinceEpoch;
        sliceBeginPosition = details.localPosition;
        sliceEnd = details.localPosition;
      },
      onPanUpdate: (DragUpdateDetails details) {
        sliceEnd = details.localPosition;
      },
      onPanEnd: (DragEndDetails details) {
        int nowMS = DateTime.now().millisecondsSinceEpoch;
        if (nowMS - sliceBeginMoment! < 1250 &&
            (sliceEnd! - sliceBeginPosition!).distanceSquared > 25.0) {
          setState(() {
            Offset worldSliceBegin = Offset(sliceBeginPosition!.dx / ppu,
                (widget.screenSize!.height - sliceBeginPosition!.dy) / ppu);
            Offset worldSliceEnd = Offset(sliceEnd!.dx / ppu,
                (widget.screenSize!.height - sliceEnd!.dy) / ppu);
            this.slices.add(Slice(worldSliceBegin, worldSliceEnd));
            Offset direction = worldSliceEnd - worldSliceBegin;

            worldSliceBegin = worldSliceBegin - direction;
            worldSliceEnd = worldSliceEnd + direction;
            List<PieceOfFruit> toRemove = [];
            for (PieceOfFruit f in fruit) {
              double elapsedSeconds = (nowMS - f.createdMS!) / 1000.0;
              Offset currPos = f.flightPath!.getPosition(elapsedSeconds);
              double currAngle = f.flightPath!.getAngle(elapsedSeconds);
              List<List<Offset>> sliceParts = getSlicePaths(worldSliceBegin,
                  worldSliceEnd, f.type!.unitSize, currPos, currAngle);

              if (sliceParts.isNotEmpty) {
                toRemove.add(f);
                slicedFruit.add(SlicedFruit(
                    slice: sliceParts[0],
                    flightPath: FlightPath(
                        angle: currAngle,
                        angularVelocity: f.flightPath!.angularVelocity! -
                            .25 +
                            r.nextDouble() * .5,
                        position: currPos,
                        velocity: const Offset(-1.0, 2.0)),
                    type: f.type));
                slicedFruit.add(SlicedFruit(
                    slice: sliceParts[1],
                    flightPath: FlightPath(
                        angle: currAngle,
                        angularVelocity: f.flightPath!.angularVelocity! -
                            .25 +
                            r.nextDouble() * .5,
                        position: currPos,
                        velocity: const Offset(1.0, 2.0)),
                    type: f.type));
              }
            }
            if (toRemove.isNotEmpty) {
              toRemove.forEach((item) {
                if (item.type!.name.contains(FruitType.c4.name)) {
                  Navigator.of(context, rootNavigator: true).pushReplacement(
                    MaterialPageRoute(
                        builder: (context) => GameOverLayout(
                              screenSize: widget.screenSize,
                              worldSize: widget.worldSize,
                            )),
                  );
                }
              });
            }
            sliced += toRemove.length;

            fruit.removeWhere((e) => toRemove.contains(e));
          });
        }
      },
    );
  }
}
