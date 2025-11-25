import 'package:game_on/generated/assets.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:game_on/view/home/rummy/teen_patti/user_interface/components/players_positioning.dart';
import 'package:game_on/view/home/rummy/teen_patti/user_interface/components/user_control_panel.dart';
import 'package:provider/provider.dart';
import '../../../../../../material_imports.dart';
import '../../view_model/service/game_services.dart';

class GameScreenActivity extends StatefulWidget {
  const GameScreenActivity({super.key});

  @override
  State<GameScreenActivity> createState() => _GameScreenActivityState();
}

class _GameScreenActivityState extends State<GameScreenActivity>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Consumer<TeenPattiGameController>(builder: (context, gameCon, _) {
      return Scaffold(
        backgroundColor: AppColors.darkColor,
        body: ContBox(
          height: Sizes.screenHeight,
          width: Sizes.screenWidth,
          image: const DecorationImage(
              image: AssetImage(Assets.teenPattiHomeBg),
              fit: BoxFit.cover),
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: Sizes.screenHeight / 2,
                child: ContBox(
                  clipBehavior: Clip.none,
                  padding: const EdgeInsets.all(0),
                  alignment: Alignment.topCenter,
                  height: Sizes.screenHeight < 1000 || Sizes.screenHeight < 700
                      ? Sizes.screenHeight / 2.7
                      : Sizes.screenHeight / 2,
                  width: Sizes.screenHeight < 1000 || Sizes.screenHeight < 700
                      ? Sizes.screenWidth/0.9
                      : Sizes.screenWidth,
                  image: const DecorationImage(
                      image: AssetImage(Assets.teenPattiGameB),
                      fit: BoxFit.fill,
                      alignment: Alignment.topCenter),
                  child: Image.asset(
                    Assets.teenPattiLadyImg,
                    height: Sizes.screenHeight < 1000
                        ? Sizes.screenHeight / 10
                        : Sizes.screenHeight / 8,
                  ),
                ),
              ),
              Column(
                  children: [
               const Spacer(),
                ContBox(
                    height: Sizes.screenWidth < 1000 || Sizes.screenWidth < 700
                        ? Sizes.screenHeight / 18
                        : Sizes.screenHeight / 4.5,
                    clipBehavior: Clip.none,
                    child: const PlayerPositioning()),
                const UserControlPanelSection(),

              ])
            ],
          ),
        ),
      );
    });
  }
}