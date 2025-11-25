import 'package:flutter/foundation.dart';
import 'package:game_on/Plinko/my_game.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/plinko/lesson_02/game_lesson_02.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:flutter/material.dart';
import 'package:game_on/res/components/text_widget.dart';
import 'package:game_on/utils/routes/routes_name.dart';
import 'package:game_on/view/home/casino/andar_bahar/andar_home_page.dart';
import 'package:game_on/view/home/casino/dragon_tiger_new/dragon_tiger.dart';
import 'package:game_on/view/home/casino/red_black_game/red_black_home_new.dart';
import 'package:game_on/view/home/casino/seven_up_down_new/seven_up_down_new.dart';
import 'package:game_on/view/home/lottery/trx/trx.dart';
import 'package:game_on/view/home/lottery/wingo/win_go.dart';
import 'package:game_on/view/home/mini/Aviator/home_page_aviator.dart';
import 'package:game_on/view/home/mini/head_tail/head_tail_home.dart';
import 'package:game_on/view/home/mini/kino_home_directory/keno_home.dart';
import 'package:game_on/view/home/mini/mines/mines.dart';
import 'package:game_on/view/home/mini/titli_kabootar/view/titli_home.dart';
import 'package:game_on/view/home/rummy/teen_patti/view_model/service/game_services.dart';
import 'package:provider/provider.dart';

class CategoryElement extends StatefulWidget {
  final int selectedCategoryIndex;
  const CategoryElement({super.key, required this.selectedCategoryIndex});

  @override
  State<CategoryElement> createState() => _CategoryElementState();
}

class _CategoryElementState extends State<CategoryElement>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    final gameCon = Provider.of<TeenPattiGameController>(context);
    List<MiniGameModel> originalGameList = [
      MiniGameModel(
          image: Assets.categoryPlinko,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => MyGameWidget(game: PlinkoMains())),
            );
          }),
      MiniGameModel(
          image: Assets.titliGamePic,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const TitliHomeScreen()),
            );
          }),
      MiniGameModel(
          image: Assets.categoryMines,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const Mines()),
            );
          }),
      MiniGameModel(
          image: Assets.categoryAviator,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const GameAviator()),
            );
          }),
      MiniGameModel(
          image: Assets.categoryKeno,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const KenoGame()),
            );
          }),
      MiniGameModel(
          image: Assets.categoryHeadsTailsCat,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const HeadTailHome(
                        gameId: '14',
                        tittle: 'Head & Tail',
                      )),
            );
          }),
    ];
    List<MiniGameModel> lotteryGameList = [
      MiniGameModel(
          image: Assets.categoryWingo,
          onTap: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => const WinGo()));
          }),
      MiniGameModel(
          image: Assets.categoryTrxCol,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const Trx()),
            );
          }),
      // MiniGameModel(
      //     image: Assets.categoryGameOnLottery,
      //     onTap: () {
      //       Navigator.pushNamed(context, RoutesName.gameOnScreen);
      //     }),
    ];
    List<MiniGameModel> casinoGameList = [
      MiniGameModel(
          image: Assets.categoryLimbo,
          onTap: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const DragonTiger(gameId: '10')));
          }),
      MiniGameModel(
          image: Assets.categoryAndarBaharCat,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const AndarBaharHome(
                        gameId: '13',
                      )),
            );
          }),
      MiniGameModel(
          image: Assets.categoryDLucky12,
          onTap: () {
            Navigator.pushNamed(context, RoutesName.luckyCard12Portrait);
          }),
      MiniGameModel(
          image: Assets.categoryDLucky16,
          onTap: () {
            Navigator.pushNamed(context, RoutesName.luckyCard16Portrait);
          }),
      MiniGameModel(
          image: Assets.categoryDTripleChance,
          onTap: () {
            Navigator.pushNamed(context, RoutesName.tripleChancePortrait);
          }),
      MiniGameModel(
          image: Assets.categoryFunTarget,
          onTap: () {
            Navigator.pushNamed(context, RoutesName.funTargetPortrait);
          }),
      MiniGameModel(
          image: Assets.categoryRedBlackGameLogo,
          onTap: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) =>
                        const RedBlackHomeScreen(gameId: '16')));
          }),
      MiniGameModel(
          image: Assets.categoryUpDownGameLogo,
          onTap: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const SevenUpDownScreen()));
          }),
    ];
    List<MiniGameModel> rummyGameList = [
      MiniGameModel(
          image: Assets.categoryDSpin2Win,
          onTap: () {
            Navigator.pushNamed(context, RoutesName.spinToWinPortrait);
          }),
      // MiniGameModel(
      //     image: Assets.categoryTeenPatti,
      //     onTap: () {
      //       gameCon.joinGame(context).then((v) {
      //         if (v) {
      //           gameCon.startListeningToGame(context, this);
      //         } else {
      //           debugPrint('something went wrong');
      //         }
      //       });
      //     }),
      // MiniGameModel(
      //     image: Assets.categoryIcLauncher,
      //     onTap: () {
      //       Navigator.push(
      //         context,
      //         MaterialPageRoute(builder: (context) => const AllTableScreen()),
      //       );
      //     }),
    ];
    return widget.selectedCategoryIndex == 0
        ? Padding(
            padding: EdgeInsets.symmetric(
                horizontal: width * 0.05, vertical: height * 0.01),
            child: Column(
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.local_fire_department,
                      color: AppColors.primaryContColor,
                      size: 30,
                    ),
                    textWidget(
                        text: "Lottery".toUpperCase(),
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: AppColors.whiteColor),
                  ],
                ),
                SizedBox(
                  height: height * 0.03,
                ),
                GridView.builder(
                  padding: EdgeInsets.zero,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, childAspectRatio: kIsWeb ? 1.5 : 1),
                  shrinkWrap: true,
                  itemCount: lotteryGameList.length,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: lotteryGameList[index].onTap,
                      child: Center(
                        child: Container(
                          margin: const EdgeInsets.all(4),
                          height: height * 0.25,
                          width: width * 0.5,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              image: DecorationImage(
                                fit: BoxFit.fill,
                                image: AssetImage(
                                  lotteryGameList[index].image,
                                ),
                              )),
                          //  color: Colors.deepPurpleAccent,
                        ),
                      ),
                    );
                  },
                )
              ],
            ),
          )
        : widget.selectedCategoryIndex == 1
            ? Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: width * 0.05, vertical: height * 0.01),
                child: Column(
                  children: [
                    Row(
                      children: [
                        SizedBox(
                            height: height * 0.05,
                            width: width * 0.05,
                            child: const VerticalDivider(
                              thickness: 3,
                              color: AppColors.whiteColor,
                            )),
                        textWidget(
                            text: "Original".toUpperCase(),
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: AppColors.whiteColor),
                      ],
                    ),
                    SizedBox(
                      height: height * 0.03,
                    ),
                    GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 9.0,
                              mainAxisSpacing: 9.0,
                              childAspectRatio: 1.5),
                      shrinkWrap: true,
                      itemCount: originalGameList.length,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: originalGameList[index].onTap,
                          child: Center(
                            child: Container(
                              height: height * 0.25,
                              width: width * 0.5,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    fit: BoxFit.fill,
                                    image: AssetImage(
                                      originalGameList[index].image,
                                    ),
                                  )),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              )
            : widget.selectedCategoryIndex == 2
                ? Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: width * 0.05, vertical: height * 0.01),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            SizedBox(
                                height: height * 0.05,
                                width: width * 0.05,
                                child: const VerticalDivider(
                                  thickness: 3,
                                  color: AppColors.whiteColor,
                                )),
                            textWidget(
                                text: "Casino".toUpperCase(),
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: AppColors.whiteColor),
                          ],
                        ),
                        SizedBox(
                          height: height * 0.03,
                        ),
                        GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 9.0,
                                  mainAxisSpacing: 9.0,
                                  childAspectRatio: 1.5),
                          shrinkWrap: true,
                          itemCount: casinoGameList.length,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            return InkWell(
                              onTap: casinoGameList[index].onTap,
                              child: Center(
                                child: Container(
                                  margin: const EdgeInsets.all(4),
                                  height: height * 0.25,
                                  width: width * 0.5,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      image: DecorationImage(
                                        fit: BoxFit.fill,
                                        image: AssetImage(
                                          casinoGameList[index].image,
                                        ),
                                      )),
                                  //  color: Colors.deepPurpleAccent,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  )
                : widget.selectedCategoryIndex == 3
                    ? Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: width * 0.05, vertical: height * 0.01),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                SizedBox(
                                    height: height * 0.05,
                                    width: width * 0.05,
                                    child: const VerticalDivider(
                                      thickness: 3,
                                      color: AppColors.whiteColor,
                                    )),
                                textWidget(
                                    text: "Rummy".toUpperCase(),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                    color: AppColors.whiteColor),
                              ],
                            ),
                            SizedBox(
                              height: height * 0.03,
                            ),
                            GridView.builder(
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      crossAxisSpacing: 9.0,
                                      mainAxisSpacing: 9.0,
                                      childAspectRatio: kIsWeb ? 1.5 : 1),
                              shrinkWrap: true,
                              itemCount: rummyGameList.length,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                return InkWell(
                                  onTap: rummyGameList[index].onTap,
                                  child: Container(
                                    margin: const EdgeInsets.all(4),
                                    height: height * 0.25,
                                    width: width * 0.5,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        image: DecorationImage(
                                          fit: BoxFit.fill,
                                          image: AssetImage(
                                            rummyGameList[index].image,
                                          ),
                                        )),
                                    //  color: Colors.deepPurpleAccent,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      )
                    : Image.asset(
                        Assets.imagesComingSoon,
                        fit: BoxFit.cover,
                        height: height * 0.25,
                        width: width * 0.8,
                      );
  }

  lotteryContainer(double height, double width, String title, String subtitle,
      VoidCallback onTap, String imagePath) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: height * 0.2,
        width: width * 0.9,
        decoration: BoxDecoration(
            gradient: AppColors.unSelectedColor,
            borderRadius: BorderRadius.circular(10)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              height: height * 0.15,
              width: width * 0.24,
              decoration: BoxDecoration(
                  gradient: AppColors.loginSecondaryGrad,
                  borderRadius: BorderRadius.circular(10)),
              child: Image.asset(imagePath),
            ),
            SizedBox(
              height: height * 0.15,
              width: width * 0.55,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        title.toUpperCase(),
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 20),
                      ),
                      Container(
                        height: height * 0.04,
                        width: width * 0.22,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: AppColors.loginSecondaryGrad,
                        ),
                        child: const Center(
                          child: Text(
                            "GO →",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: AppColors.whiteColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: height * 0.01,
                  ),
                  Align(
                    alignment: Alignment.topLeft,
                    child: Container(
                      height: height * 0.04,
                      width: width * 0.52,
                      decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(5)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          const Text(
                            "   The HighTest bonus in history",
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 8),
                          ),
                          Container(
                            height: height * 0.03,
                            width: width * 0.005,
                            color: Colors.white,
                          ),
                          const Text(
                            "0.00",
                            style: TextStyle(
                                color: AppColors.whiteColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: height * 0.01,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: height * 0.02,
                        width: width * 0.005,
                        color: Colors.white,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      SizedBox(
                        width: width * 0.48,
                        child: Text(
                          subtitle,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 9),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LotteryModel {
  final String titleText;
  final String subTitleText;
  final String gameText;
  final String? member;
  final String? memberImage;
  final String decorationImage;
  final String? decoImage;
  final String? winAmount;
  final VoidCallback? onTap;
  LotteryModel(
      {required this.titleText,
      required this.subTitleText,
      required this.gameText,
      this.member,
      this.memberImage,
      required this.decorationImage,
      this.decoImage,
      this.winAmount,
      this.onTap});
}

class MiniGameModel {
  final String image;
  final VoidCallback? onTap;
  MiniGameModel({required this.image, this.onTap});
}

class RummyListModel {
  final String image;
  final VoidCallback? onTap;
  RummyListModel({required this.image, this.onTap});
}
