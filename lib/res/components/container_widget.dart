import 'package:game_on/res/aap_colors.dart';

import '../../material_imports.dart';

Widget paddingContainer({required child}) {
  return Container(
      padding:
          EdgeInsets.fromLTRB(width * 0.05, height * 0.02, width * 0.05, 0),
      height: height,
      width: width,
      decoration: const BoxDecoration(gradient: AppColors.bgGrad),
      child: child);
}

Widget verticalBorder({Color? color}) {
  return Container(
    height: height * 0.03,
    width: 1.5,
    color: color,
  );
}

Widget horizontalBorder({Color? color}) {
  return Container(
    height: 1,
    width: width*0.3,
    color: color,
  );
}