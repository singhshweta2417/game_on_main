import 'package:flutter/material.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/view/home/rummy/call_break/res/app_color.dart';
import 'package:game_on/view/home/rummy/call_break/res/app_constant.dart';
import 'package:game_on/view/home/rummy/call_break/res/const_text.dart';
import 'package:game_on/view/home/rummy/call_break/view/controller/card_controller.dart';
import 'package:game_on/view/home/rummy/call_break/view/widgets/player_card.dart';
import 'package:game_on/view/home/rummy/call_break/view/widgets/select_bid_popup.dart';
import 'package:provider/provider.dart';
import '../firebase_service/game_services.dart';
import '../view_model/services/game_service_view_model.dart';

class CallBreakScreen extends StatefulWidget {
  const CallBreakScreen({super.key});

  @override
  State<CallBreakScreen> createState() => _CallBreakScreenState();
}

class _CallBreakScreenState extends State<CallBreakScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final gameService =
          Provider.of<GameServiceViewModel>(context, listen: false);
      final cardCon = Provider.of<CardController>(context, listen: false);
      if (gameService.activeGame != null) {
        final playerDetails =
            gameService.activeGame?[GameServices.playerDetails];
        cardCon.cardAndPlayerPositionStartAndEnd(playerDetails.length);
      } else {
        Future.delayed(const Duration(milliseconds: 200), () {
          if (mounted && gameService.activeGame != null) {
            final playerDetails =
                gameService.activeGame?[GameServices.playerDetails];
            if (cardCon.startCardPosition.isEmpty) {
              cardCon.cardAndPlayerPositionStartAndEnd(playerDetails.length);
            }
          }
        });
      }
      cardCon.setGameLoading(true);
      Future.delayed(const Duration(seconds: 2), () {
        cardCon.setGameLoading(false);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final cardCon = Provider.of<CardController>(context);
    final gameServiceVM = Provider.of<GameServiceViewModel>(context);
    final playerDetails = gameServiceVM.activeGame?[GameServices.playerDetails];
    final uiOrderedPlayers = gameServiceVM.uiOrderedPlayers;
    final currentTurnPlayerId = gameServiceVM
        .activeGame?[GameServices.currentTurnPlayerId]
        .toString()
        .trim();
    print("currentTurnPlayerId $currentTurnPlayerId");
    if (cardCon.afterAnimationDoneBidPopupOpen &&
        gameServiceVM.activeGame?[GameServices.gameStatus] == 3) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        cardCon.setAfterAnimationDoneBidPopupOpen(false);
        showModalBottomSheet(
          backgroundColor: Colors.transparent,
          context: context,
          isDismissible: false,
          enableDrag: false,
          useRootNavigator: false,
          isScrollControlled: true,
          builder: (_) => const SelectBidPopup(),
        );
      });
    }
    return Scaffold(
      body: cardCon.isGameLoading
          ? Container(
              alignment: Alignment.center,
              height: screenHeight,
              width: screenWidth,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(Assets.imageDashBg),
                  fit: BoxFit.fill,
                ),
              ),
              child: const ConstText(text: "Wetting game start.... "),
            )
          : Stack(
              children: [
                Container(
                    alignment: Alignment.topCenter,
                    height: screenHeight,
                    width: screenWidth,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(Assets.imageDashBg),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Container(
                      margin: EdgeInsets.only(top: screenHeight * 0.06),
                      height: screenHeight * 0.278,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 10),
                                child: GestureDetector(
                                  onTap: () {
                                    cardCon.reverseAnimationWinnerIndex(1);
                                  },
                                  child: Container(
                                    height: 40,
                                    width: 40,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                          color: AppColor.white, width: 1),
                                    ),
                                    child: const Icon(Icons.settings,
                                        color: AppColor.white),
                                  ),
                                ),
                              ),
                              Container(
                                width: screenWidth * 0.15,
                                decoration: const BoxDecoration(
                                  color: AppColor.scoreBgColor,
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    bottomLeft: Radius.circular(10),
                                  ),
                                  border: Border(
                                    top: BorderSide(
                                      color: AppColor.scoreYouColor,
                                      width: 3,
                                    ),
                                    left: BorderSide(
                                      color: AppColor.scoreYouColor,
                                      width: 3,
                                    ),
                                    bottom: BorderSide(
                                      color: AppColor.scoreYouColor,
                                      width: 3,
                                    ),
                                  ),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    elementsBold(text: "Score"),
                                    ...List.generate(playerDetails.length,
                                        (index) {
                                      final player = playerDetails[index];
                                      final playerStats =
                                          gameServiceVM.activeGame?[
                                              GameServices.playerStats];
                                      final stats = playerStats != null &&
                                              playerStats[player[
                                                      GameServices.playerId]] !=
                                                  null
                                          ? playerStats[
                                              player[GameServices.playerId]]
                                          : {};
                                      return Container(
                                        height: screenHeight * 0.04,
                                        color: gameServiceVM.userId ==
                                                player[GameServices.playerId]
                                            ? AppColor.scoreYouColor
                                            : Colors.transparent,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Container(
                                              alignment: Alignment.center,
                                              height: 23,
                                              width: 23,
                                              decoration: BoxDecoration(
                                                color:
                                                    cardCon.playerColors[index],
                                                shape: BoxShape.circle,
                                              ),
                                              child: elementsBold(
                                                  text:
                                                      "${player[GameServices.playerName][0].toUpperCase() ?? ""}"),
                                            ),
                                            ConstText(
                                              text:
                                                  "${stats[GameServices.roundWins] ?? 0}",
                                              fontWeight: AppConstant.extraBold,
                                            ),
                                          ],
                                        ),
                                      );
                                    }),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
                              // cardCon.cardAndPlayerPositionStartAndEnd(2);
                              // for (int i = 0; i < uiOrderedPlayers.length; i++) {
                              //   final player = uiOrderedPlayers[i];
                              //   final Offset startPosition = cardCon.startCardPosition[i];
                              //   print('Player ${player['player_name']} at position $i => start: $startPosition');
                              // }
                            },
                            child: Container(
                              alignment: Alignment.bottomCenter,
                              height: screenHeight * 0.054,
                              width: screenWidth * 0.25,
                              decoration: BoxDecoration(
                                color: AppColor.lightGreen.withAlpha(100),
                                borderRadius: AppBorders.largeRadius,
                              ),
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  AppConstant.spaceHeight2,
                                  elementsBold(
                                    text:
                                        "POT : ${gameServiceVM.activeGame?[GameServices.gameInfo][GameServices.joiningAmount]}",
                                    maxLines: 1,
                                    textAlign: TextAlign.center,
                                  ),
                                  const Divider(
                                      height: 0.5,
                                      thickness: 1,
                                      color: Colors.green),
                                  elementsBold(
                                    text:
                                        "ROUND ${gameServiceVM.activeGame?[GameServices.currentRound]}/2",
                                    maxLines: 1,
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          ConstText(text: gameServiceVM.userId.toString())
                        ],
                      ),
                    )),
                if (cardCon.isStartShuffle)
                  for (int i = 0; i < cardCon.totalShuffleCard; i++)
                    AnimatedPositioned(
                      duration: Duration(milliseconds: 600 + (i % 10) * 80),
                      curve: Curves.easeInOutQuad,
                      left: cardCon.cardPositions[i].dx + 11,
                      top: cardCon.cardPositions[i].dy + 5,
                      child: Container(
                        width: screenWidth * 0.13,
                        height: screenHeight * 0.09,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          image: const DecorationImage(
                            image: AssetImage(Assets.imagesCardBg),
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                    ),
                ...List.generate(
                  cardCon.bottomCardImages.length,
                  (index) => _buildCard(index, cardCon, gameServiceVM),
                ),
                ...cardCon.finalCardPosition.map((position) {
                  return Positioned(
                    left: position.dx,
                    top: position.dy,
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      height: screenHeight * 0.07,
                      width: screenWidth * 0.11,
                      decoration: BoxDecoration(
                        color: AppColor.lightGreen.withAlpha(100),
                        borderRadius: AppBorders.smallRadius,
                      ),
                    ),
                  );
                }),
                ...cardCon.ghostEffectCards.map((card) {
                  return Positioned(
                    left: card.position.dx,
                    top: card.position.dy,
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 600),
                      opacity: card.opacity ?? 0.0,
                      child: Image.asset(
                        card.imagePath,
                        width: screenWidth * 0.11,
                        height: screenHeight * 0.075,
                        fit: BoxFit.fill,
                      ),
                    ),
                  );
                }),
                ...cardCon.movingCards.map((card) {
                  return AnimatedPositioned(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeInOut,
                    left: card.position.dx,
                    top: card.position.dy,
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 300),
                      opacity: card.opacity ?? 1.0,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          card.imagePath,
                          height: screenHeight * 0.07,
                          width: screenWidth * 0.11,
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  );
                }),
                if (playerDetails != null) ...[
                  for (int i = 0; i < uiOrderedPlayers.length; i++)
                    Positioned(
                      left: cardCon.startCardPosition[i].dx,
                      top: cardCon.startCardPosition[i].dy,
                      child: PlayerCard(
                        boxColor: cardCon.playerColors[i],
                        playerName: uiOrderedPlayers[i]
                            [GameServices.playerName],
                        imagePath: cardCon.playerImg[i],
                        startTimer: uiOrderedPlayers[i]
                                    [GameServices.playerId] ==
                                currentTurnPlayerId &&
                            gameServiceVM
                                    .activeGame?[GameServices.timerIsActive] ==
                                true,
                        remainingDuration: gameServiceVM
                            .activeGame?[GameServices.currentTimerLeft],
                        bid:
                            '${gameServiceVM.activeGame?[GameServices.playerStats]?[uiOrderedPlayers[i][GameServices.playerId]]?[GameServices.roundWins] ?? 0} '
                            '/ ${gameServiceVM.activeGame?[GameServices.playerStats]?[uiOrderedPlayers[i][GameServices.playerId]]?[GameServices.bid] ?? 0}',
                      ),
                    ),
                ],
              ],
            ),
      // bottomSheet: SelectBidPopup(),
    );
  }

  Widget _buildCard(
      int index, CardController cardCon, GameServiceViewModel gameServiceVM) {
    final isCurrentPlayerTurn = gameServiceVM.userId ==
        gameServiceVM.activeGame?[GameServices.currentTurnPlayerId];
    final isFlipped = cardCon.isFlipped[index];
    // final isHighlighted = cardCon.isHighlighted[index];
    final isHighlighted = cardCon.bottomCardImages[index].isHighlighted;

    return AnimatedPositioned(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOut,
      left: cardCon.positions[index].dx,
      bottom: cardCon.positions[index].dy,
      child: isFlipped
          ? (isCurrentPlayerTurn && isHighlighted)
              ? GestureDetector(
                  onTap: () {
                    // Optional: tap feedback
                  },
                  child: Draggable(
                    data: cardCon.bottomCardImages[index].cardImage,
                    feedback: Opacity(
                      opacity: 0.7,
                      child: _buildCardImage(index, cardCon,
                          scale: 0.8, isCurrentPlayerTurn: true),
                    ),
                    childWhenDragging: const SizedBox.shrink(),
                    child: _buildCardImage(index, cardCon,
                        isCurrentPlayerTurn: true),
                    onDragEnd: (details) {
                      cardCon.playUserCard(gameServiceVM, index);
                    },
                  ),
                )
              : _buildCardImage(index, cardCon,
                  isCurrentPlayerTurn: isCurrentPlayerTurn)
          : Image.asset(
              Assets.imagesCardBg,
              width: screenWidth * 0.16,
              height: screenHeight * 0.10,
            ),
    );
  }

  Widget _buildCardImage(
    int index,
    CardController cardCon, {
    double scale = 1.0,
    bool isCurrentPlayerTurn = false,
  }) {
    final isHighlighted =
        isCurrentPlayerTurn && cardCon.bottomCardImages[index].isHighlighted;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      width: isHighlighted
          ? screenWidth * 0.17 * scale
          : screenWidth * 0.16 * scale,
      height: isHighlighted
          ? screenHeight * 0.11 * scale
          : screenHeight * 0.10 * scale,
      decoration: BoxDecoration(
        // color: Colors.white,
        borderRadius: BorderRadius.circular(10), // Border radius
        boxShadow: isHighlighted
            ? []
            : [
                BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  blurRadius: 8,
                  spreadRadius: 2,
                  offset: const Offset(2, 4),
                ),
              ],
        border: Border.all(
          color: Colors.grey.shade400,
          width: 1.5,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8), // Same radius as Container
        child: Opacity(
          opacity: isHighlighted ? 1.0 : 0.9,
          child: Image.asset(
            cardCon.bottomCardImages[index].cardImage,
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }
}
