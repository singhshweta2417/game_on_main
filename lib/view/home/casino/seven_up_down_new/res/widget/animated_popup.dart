import 'package:flutter/material.dart';
import 'package:game_on/main.dart';


class CustomPopup extends StatefulWidget {
  const CustomPopup({super.key});

  @override
  _CustomPopupState createState() => _CustomPopupState();
}

class _CustomPopupState extends State<CustomPopup>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _animation = Tween<double>(begin: -1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.fastOutSlowIn,
      ),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (BuildContext context, Widget? child) {
        return Transform(
          transform: Matrix4.translationValues(
              0.0, _animation.value * MediaQuery.of(context).size.height, 0.0),
          child: Container(
            height: height * 0.3,
            width: width * 0.1,
            decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/seven_up_down_new/Ludo_dice.gif"),
                  scale: 2),
            ),
          ),
        );
      },
    );
  }
}