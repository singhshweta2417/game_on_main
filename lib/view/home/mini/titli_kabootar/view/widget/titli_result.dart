import 'package:game_on/generated/assets.dart';
import 'package:game_on/material_imports.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:game_on/res/components/text_widget.dart';
import 'package:game_on/view/home/mini/titli_kabootar/res/font_size.dart';
import 'package:game_on/view/home/mini/titli_kabootar/view_model/get_amount_view_model.dart';
import 'package:game_on/view/home/mini/titli_kabootar/view_model/result_view_model.dart';
import 'package:provider/provider.dart';

class TitliResultScreen extends StatefulWidget {
  const TitliResultScreen({super.key});

  @override
  State<TitliResultScreen> createState() => _TitliResultScreenState();
}

class _TitliResultScreenState extends State<TitliResultScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<ResultViewModel>(
      builder: (context, rvm, child) {
        if (rvm.resultModel?.data == null || rvm.resultModel!.data!.isEmpty) {
          return const Center(
            child: Text(
              "No results available",
              style: TextStyle(color: AppColors.white),
            ),
          );
        }

        final resultData = rvm.resultModel!.data!;
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  alignment: Alignment.bottomCenter,
                  height: height * 0.08,
                  width: width * 0.8,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(Assets.titliHistoryBg),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: resultData.isNotEmpty
                        ? List.generate(
                            resultData.length > 2 ? resultData.length - 2 : 0,
                            (index) {
                            final reversedIndex = resultData.length - 2 - index;
                            final itemImage = resultData[reversedIndex];
                            return Container(
                              margin: EdgeInsets.symmetric(
                                  horizontal: width * 0.01,
                                  vertical: height * 0.02),
                              width: height * 0.035,
                              decoration: BoxDecoration(
                                image: itemImage.image != null &&
                                        itemImage.image.isNotEmpty
                                    ? DecorationImage(
                                        image: NetworkImage(itemImage.image),
                                        fit: BoxFit.fill,
                                      )
                                    : null,
                              ),
                            );
                          })
                        : [
                            const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          ],
                  ),
                ),
                // Left Side Image (First Image)
                if (resultData.isNotEmpty && resultData.last.image != null)
                  Positioned(
                    right: width * 0.8,
                    top: height * 0.02,
                    child: Column(
                      children: [
                        textWidget(
                            text: "OLD",
                            fontSize: 10,
                            color: AppColors.red,
                            fontWeight: FontWeight.bold),
                        Container(
                          width: height * 0.04,
                          height: height * 0.045,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage(rvm.getLastResult!.image!),
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                // Right Side Image (Last Image)
                if (resultData.length > 1 && resultData.first.image != null)
                  Positioned(
                    left: width * 0.8,
                    top: height * 0.02,
                    child: Column(
                      children: [
                        textWidget(
                          text: "RECENT",
                          fontSize: 10,
                          color: AppColors.green,
                          fontWeight: FontWeight.bold,
                        ),
                        Container(
                          width: height * 0.04,
                          height: height * 0.045,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage(rvm.getFirstResult?.image!),
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            spaceHeight25,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    textWidget(
                      text: "Games No : ${(resultData.first.gamesNo ?? 0) + 1}",
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                      fontSize: 10,
                    ),
                    Consumer<GetAmountViewModel>(
                        builder: (context, gav, child) {
                      return Container(
                        height: height * 0.065,
                        width: width * 0.4,
                        decoration: const BoxDecoration(
                            image: DecorationImage(
                                image: AssetImage(Assets.titliPlayWinBox),
                                fit: BoxFit.fill)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            textWidget(
                              text: gav.getAmountModel?.data?.totalAmount
                                      .toString() ??
                                  '0',
                              color: AppColors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                            textWidget(
                              text: gav.getAmountModel?.data?.winAmount
                                      .toString() ??
                                  '0', //gav.getAmountModel!.data!.winAmount==null?"0":
                              color: AppColors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
                Container(
                  alignment: Alignment.center,
                  padding:
                      EdgeInsets.only(top: height * 0.02, left: width * 0.07),
                  height: height * 0.065,
                  width: width * 0.4,
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage(Assets.titliMinMax),
                          fit: BoxFit.fill)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      textWidget(
                        text: "1",
                        fontSize: 15,
                        textAlign: TextAlign.center,
                        color: AppColors.white,
                      ),
                      textWidget(
                          text: "500", fontSize: 15, color: AppColors.white),
                    ],
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
