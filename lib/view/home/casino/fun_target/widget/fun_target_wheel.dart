import 'dart:math';
import 'package:flutter/material.dart';
import 'package:game_on/view/home/casino/fun_target/controller/fun_target_controller.dart';

class FunTargetWheel extends StatefulWidget {
  final FunTargetController controller;
  final String pathImage;
  final double withWheel;
  final int pieces;
  final double offset;
  final int speed;

  const FunTargetWheel({
    super.key,
    required this.controller,
    required this.pathImage,
    required this.withWheel,
    this.offset = 0,
    required this.pieces,
    this.speed = 600,
  });

  @override
  State<FunTargetWheel> createState() => _FunTargetWheelState(controller);
}

class _FunTargetWheelState extends State<FunTargetWheel>
    with TickerProviderStateMixin {
  _FunTargetWheelState(FunTargetController controller) {
    controller.funStartWheel = startWheel;
    controller.funStopWheel = stopWheel;
  }

  late final AnimationController _controllerStart = AnimationController(
    duration: Duration(milliseconds: widget.speed * 2),
    vsync: this,
  );

  late final AnimationController _controllerFinish = AnimationController(
    duration: Duration(milliseconds: widget.speed * 5),
    vsync: this,
  );

  late final AnimationController _controllerMiddle = AnimationController(
    duration: Duration(milliseconds: widget.speed * 2),
    vsync: this,
  );

  int statusWheel = 0;
  bool isNhanKetQua = false;
  int indexResult = 0;
  double angle = 0;
  int pieces = 0;
  List<String> items = [];
  bool isStart = false;

  @override
  void initState() {
    super.initState();
    pieces = widget.pieces;
    _controllerStart.addStatusListener((status) {
      if (!isStart) return;
      if (status == AnimationStatus.completed) {
        if (!isNhanKetQua) {
          _controllerStart.reset();
          _controllerStart.forward();
        } else {
          setState(() {
            statusWheel = 1;
            _controllerStart.stop();
            _controllerMiddle.forward();
          });
        }
      }
    });

    _controllerMiddle.addListener(() {
      if (!isStart) return;
      double radius = indexResult / pieces + widget.offset;
      if (_controllerMiddle.value >= radius) {
        setState(() {
          statusWheel = 2;
          angle = radius * 2 * pi;
          _controllerMiddle.stop();
          _controllerFinish.forward();
        });
      }
    });
  }

  reset() {
    setState(() {});
    isStart = false;
    statusWheel = 0;
    angle = 0;
    _controllerMiddle.reset();
    _controllerFinish.reset();
    _controllerStart.reset();
    isNhanKetQua = false;
  }

  void nhanKetQua(int index) {
    isNhanKetQua = true;
    indexResult = index;
  }

  Animation<double> getAnimation() {
    if (statusWheel == 0) return _controllerStart.view;
    if (statusWheel == 1) return _controllerMiddle.view;
    return _controllerFinish.view;
  }

  @override
  void dispose() {
    _controllerStart.dispose();
    _controllerFinish.dispose();
    _controllerMiddle.dispose();
    super.dispose();
  }

  void startWheel() {
    reset();
    isStart = true;
    _controllerStart.forward();
  }

  void stopWheel(int index) {
    nhanKetQua(index);
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: getAnimation(),
      child: Transform.rotate(
        angle: angle,
        child: Image.asset(
          widget.pathImage,
          width: widget.withWheel,
        ),
      ),
    );
  }
}
