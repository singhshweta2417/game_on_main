import 'package:game_on/res/aap_colors.dart';
import 'package:game_on/res/components/text_widget.dart';
import 'package:flutter/material.dart';

class AppBtn extends StatefulWidget {
  final String? title;
  final Color? titleColor;
  final Function()? onTap;
  final double? width;
  final double? height;
  final double? fontSize;
  final bool? loading;
  final Gradient? gradient;
  final bool hideBorder;
  final Widget? child;
  final FontWeight? fontWeight;
  final BoxBorder? border;
  final double? borderRadius;

  const AppBtn({
    Key? key,
    this.title,
    this.titleColor,
    this.onTap,
    this.width,
    this.height,
    this.fontSize,
    this.loading = false,
    this.gradient,
    this.hideBorder = false,
    this.child,
    this.fontWeight,
    this.border,
    this.borderRadius,
  }) : super(key: key);

  @override
  State<AppBtn> createState() => _AppBtnState();
}

///
class _AppBtnState extends State<AppBtn> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _scaleAnimation = Tween<double>(begin: 1, end: 0.9).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTapDown: (_) {
        _animationController.forward();
      },
      onTapUp: (_) {
        _animationController.reverse();
      },
      onTapCancel: () {
        _animationController.reverse();
      },
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Center(
            child: Transform.scale(
              scale: _scaleAnimation.value,
              child: widget.loading == true
                  ?  const CircularProgressIndicator(
                color: AppColors.whiteColor,
              ): Container(
                height: widget.height??40,
                width: widget.width ?? MediaQuery.of(context).size.width,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.bgColor,
                  border: Border.all(
                    color:AppColors.dividerColor
                  ),
                  borderRadius:BorderRadius.circular(widget.borderRadius ?? 15),
                ),
                child:textWidget(
                  text: widget.title ?? 'Press me',
                  fontSize: widget.fontSize ?? 15,
                  color: widget.titleColor ?? AppColors.whiteColor,
                  fontWeight: widget.fontWeight ?? FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

}

///
class AppBackBtn extends StatelessWidget {
  const AppBackBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15, 5, 5, 5),
      child: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: const Icon(
            Icons.arrow_back_ios_new_sharp,
            color: Colors.white,
          )),
    );
  }
}
