import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/res/view_model/profile_view_model.dart';
import 'package:game_on/view/home/rummy/call_break/firebase_service/game_services.dart';
import 'package:game_on/view/home/rummy/call_break/view/wetting_screen.dart';
import 'package:game_on/view/home/rummy/call_break/view_model/services/game_service_view_model.dart';
import 'package:provider/provider.dart';

class CardController extends ChangeNotifier {
  List<CardImageList> cardsList = [
    // Spades (♤) - colourId: 4
    CardImageList(id: 1, cardId: 2, colourId: 4, cardImage: Assets.imagesBp2),
    CardImageList(id: 2, cardId: 3, colourId: 4, cardImage: Assets.imagesBp3),
    CardImageList(id: 3, cardId: 4, colourId: 4, cardImage: Assets.imagesBp4),
    CardImageList(id: 4, cardId: 5, colourId: 4, cardImage: Assets.imagesBp5),
    CardImageList(id: 5, cardId: 6, colourId: 4, cardImage: Assets.imagesBp6),
    CardImageList(id: 6, cardId: 7, colourId: 4, cardImage: Assets.imagesBp7),
    CardImageList(id: 7, cardId: 8, colourId: 4, cardImage: Assets.imagesBp8),
    CardImageList(id: 8, cardId: 9, colourId: 4, cardImage: Assets.imagesBp9),
    CardImageList(id: 9, cardId: 10, colourId: 4, cardImage: Assets.imagesBp10),
    CardImageList(id: 10, cardId: 11, colourId: 4, cardImage: Assets.imagesBpj),
    CardImageList(id: 11, cardId: 12, colourId: 4, cardImage: Assets.imagesBpq),
    CardImageList(id: 12, cardId: 13, colourId: 4, cardImage: Assets.imagesBpk),
    CardImageList(id: 13, cardId: 14, colourId: 4, cardImage: Assets.imagesBpa),

    // Hearts (♡) - colourId: 3
    CardImageList(id: 14, cardId: 2, colourId: 3, cardImage: Assets.imagesRp2),
    CardImageList(id: 15, cardId: 3, colourId: 3, cardImage: Assets.imagesRp3),
    CardImageList(id: 16, cardId: 4, colourId: 3, cardImage: Assets.imagesRp4),
    CardImageList(id: 17, cardId: 5, colourId: 3, cardImage: Assets.imagesRp5),
    CardImageList(id: 18, cardId: 6, colourId: 3, cardImage: Assets.imagesRp6),
    CardImageList(id: 19, cardId: 7, colourId: 3, cardImage: Assets.imagesRp7),
    CardImageList(id: 20, cardId: 8, colourId: 3, cardImage: Assets.imagesRp8),
    CardImageList(id: 21, cardId: 9, colourId: 3, cardImage: Assets.imagesRp9),
    CardImageList(id: 22, cardId: 10, colourId: 3, cardImage: Assets.imagesRp10,),
    CardImageList(id: 23, cardId: 11, colourId: 3, cardImage: Assets.imagesRpj),
    CardImageList(id: 24, cardId: 12, colourId: 3, cardImage: Assets.imagesRpq),
    CardImageList(id: 25, cardId: 13, colourId: 3, cardImage: Assets.imagesRpk),
    CardImageList(id: 26, cardId: 14, colourId: 3, cardImage: Assets.imagesRpa),

    // Clubs (♣) - colourId: 2
    CardImageList(id: 27, cardId: 2, colourId: 2, cardImage: Assets.imagesBl2),
    CardImageList(id: 28, cardId: 3, colourId: 2, cardImage: Assets.imagesBl3),
    CardImageList(id: 29, cardId: 4, colourId: 2, cardImage: Assets.imagesBl4),
    CardImageList(id: 30, cardId: 5, colourId: 2, cardImage: Assets.imagesBl5),
    CardImageList(id: 31, cardId: 6, colourId: 2, cardImage: Assets.imagesBl6),
    CardImageList(id: 32, cardId: 7, colourId: 2, cardImage: Assets.imagesBl7),
    CardImageList(id: 33, cardId: 8, colourId: 2, cardImage: Assets.imagesBl8),
    CardImageList(id: 34, cardId: 9, colourId: 2, cardImage: Assets.imagesBl9),
    CardImageList(id: 35, cardId: 10, colourId: 2, cardImage: Assets.imagesBl10,),
    CardImageList(id: 36, cardId: 11, colourId: 2, cardImage: Assets.imagesBlj),
    CardImageList(id: 37, cardId: 12, colourId: 2, cardImage: Assets.imagesBlq),
    CardImageList(id: 38, cardId: 13, colourId: 2, cardImage: Assets.imagesBlk),
    CardImageList(id: 39, cardId: 14, colourId: 2, cardImage: Assets.imagesBla),

    // Diamonds (✦) - colourId: 1
    CardImageList(id: 40, cardId: 2, colourId: 1, cardImage: Assets.imagesRs2),
    CardImageList(id: 41, cardId: 3, colourId: 1, cardImage: Assets.imagesRs3),
    CardImageList(id: 42, cardId: 4, colourId: 1, cardImage: Assets.imagesRs4),
    CardImageList(id: 43, cardId: 5, colourId: 1, cardImage: Assets.imagesRs5),
    CardImageList(id: 44, cardId: 6, colourId: 1, cardImage: Assets.imagesRs6),
    CardImageList(id: 45, cardId: 7, colourId: 1, cardImage: Assets.imagesRs7),
    CardImageList(id: 46, cardId: 8, colourId: 1, cardImage: Assets.imagesRs8),
    CardImageList(id: 47, cardId: 9, colourId: 1, cardImage: Assets.imagesRs9),
    CardImageList(id: 48, cardId: 10, colourId: 1, cardImage: Assets.imagesRs10,),
    CardImageList(id: 49, cardId: 11, colourId: 1, cardImage: Assets.imagesRsj),
    CardImageList(id: 50, cardId: 12, colourId: 1, cardImage: Assets.imagesRsq),
    CardImageList(id: 51, cardId: 13, colourId: 1, cardImage: Assets.imagesRsk),
    CardImageList(id: 52, cardId: 14, colourId: 1, cardImage: Assets.imagesRsa),
  ];

  /// shuffle code start animation shuffle all 52 card
  bool isStartShuffle = false;
  int _noOfPlayerJoin = 2;
  int totalShuffleCard = 40;
  int get noOfPlayerJoin => _noOfPlayerJoin;
  List<Offset> cardPositions = [];
  void setNoOfPlayer(int v) {
    _noOfPlayerJoin = v;
    totalShuffleCard = (v == 2) ? 20 : 40;
    notifyListeners();
  }

  void startShuffleAnimation(List<dynamic> playerDetails) {
    if (isStartShuffle) return;
    restartGameAllData();
    isStartShuffle = true;
    notifyListeners();
    int cardsPerPlayer = totalShuffleCard ~/ playerDetails.length;
    cardPositions = List.generate(
      totalShuffleCard,
      (_) => Offset(screenWidth / 2 - 40, screenHeight * 0.4),
    );
    Future.delayed(const Duration(milliseconds: 500), () {
      for (int i = 0; i < totalShuffleCard; i++) {
        int playerIndex = (i ~/ cardsPerPlayer) % playerDetails.length;
        Future.delayed(Duration(milliseconds: 150 * (i % cardsPerPlayer)), () {
          cardPositions[i] = startCardPosition[playerIndex];
          notifyListeners();
        });
      }
    });
    Future.delayed(const Duration(seconds: 4), () {
      isStartShuffle = false;
      cardPositions.clear();
      notifyListeners();
      startShuffleAnimationInBottom(playerDetails);
    });
  }

  void restartGameAllData() {
    ghostEffectCards.clear();
    isStartShuffle = false;
    isReversing = false;
    // allowDragging = false;
    movingCards.clear();
    bottomCardImages.clear();
    isFlipped.clear();
    positions.clear();
    cardPositions.clear();
    notifyListeners();
  }
  void clearAllVariable() {
    isStartShuffle = false;
    _noOfPlayerJoin = 2;
    selectedEntryAmount = 0.0;
    winningAmount=0.0;
    totalShuffleCard = 40;
    cardPositions.clear();
    bottomCardImages.clear();
    isFlipped.clear();
    positions.clear();
    _afterAnimationDoneBidPopupOpen = false;
    movingCards.clear();
    isReversing = false;
    finalCardPosition.clear();
    startCardPosition.clear();
    ghostEffectCards.clear();
    _isGameLoading = true;

    notifyListeners();
  }

  // start bottom card 13 card shuffle animation
  List<CardImageList> bottomCardImages = [];
  List<bool> isFlipped = [];
  List<Offset> positions = [];
  bool _afterAnimationDoneBidPopupOpen = false;
  bool get afterAnimationDoneBidPopupOpen => _afterAnimationDoneBidPopupOpen;
  void setAfterAnimationDoneBidPopupOpen(bool v) {
    _afterAnimationDoneBidPopupOpen = v;
    notifyListeners();
  }

  void startShuffleAnimationInBottom(List<dynamic> playerDetails) async {
    bottomCardImages.clear();
    isFlipped.clear();
    positions.clear();
    final userId = ProfileViewModel().userId;
    final currentPlayer = playerDetails.firstWhere((player) => player[GameServices.playerId] == userId.toString(), orElse: () => null,);
    print("currentPlayer:$currentPlayer");
    if (currentPlayer == null) return;
    final List<dynamic> handCards = currentPlayer[GameServices.handCard] ?? [];
    handCards.sort((a, b) {
      final aSuit = a['colourId'] as int;
      final bSuit = b['colourId'] as int;
      if (aSuit != bSuit) return aSuit.compareTo(bSuit);
      return (b['cardId'] as int).compareTo(a['cardId'] as int);
    });    bottomCardImages = handCards.map<CardImageList>((card) {
          return CardImageList(
            id: card['id'],
            cardId: card['cardId'],
            colourId: card['colourId'],
            cardImage: card['cardImage'],
          );
        }).toList();
    print("bottomCardImages:${jsonEncode(bottomCardImages)}");
    isFlipped = List.generate(bottomCardImages.length, (index) => false);
    positions = List.generate(bottomCardImages.length, (index) => Offset(screenWidth * 0.4, screenHeight * 0.25),);
    notifyListeners();
    await Future.wait(
      List.generate(bottomCardImages.length, (i) async {
        await Future.delayed(Duration(milliseconds: i * 100));
        positions[i] = getCardPosition(i);
        notifyListeners();
      }),
    );
    await Future.delayed(const Duration(milliseconds: 400));
    for (int i = 0; i < bottomCardImages.length; i++) {
      await Future.delayed(const Duration(milliseconds: 300));
      isFlipped[i] = true;
      notifyListeners();
    }
    await Future.delayed(const Duration(milliseconds: 500));
     setAfterAnimationDoneBidPopupOpen(true);
  }


  Offset getCardPosition(int index) {
    int bottomRowCount = min(7, bottomCardImages.length);
    int topRowCount = bottomCardImages.length - bottomRowCount;
    double getStartX(int count) {
      double totalWidth = count * 70 - (count - 1) * 20;
      return (screenWidth - totalWidth) / 2;
    }

    int row = index < bottomRowCount ? 0 : 1;
    int col = index - (row == 0 ? 0 : bottomRowCount);
    return Offset(
      getStartX(row == 0 ? bottomRowCount : topRowCount) + col * (70 - 20),
      (screenHeight * 0.135) - (row * 70),
    );
  }

  /// start constant animation go center side move all
  List<CardData> movingCards = [];
  bool isReversing = false;
  void startSingleAnimation({
    required String imagePath,
    required Offset startOffset,
    required endOffset,
  }) {
    if (movingCards.any((card) => card.imagePath == imagePath)) return;
    movingCards.add(CardData(imagePath: imagePath, position: startOffset));
    notifyListeners();
    Future.delayed(const Duration(milliseconds: 40), () {
      int index = movingCards.indexWhere((card) => card.imagePath == imagePath);
      if (index != -1) {
        movingCards[index] = movingCards[index].copyWith(position: endOffset);
        notifyListeners();
      }
    });
  }

  List<Offset> finalCardPosition = [];
  List<Offset> startCardPosition = [];
  List<CardData> ghostEffectCards = [];

  void reverseAnimationWinnerIndex(int winnerIndex) async {
    ghostEffectCards.clear();
    print("reverseAnimationWinnerIndex start");
    if (isReversing || winnerIndex < 0 || winnerIndex >= startCardPosition.length){
      return;
    }
    isReversing = true;
    ghostEffectCards =
        movingCards
            .map(
              (card) => CardData(
                imagePath: card.imagePath,
                position: card.position,
                opacity: 0.5,
              ),
            )
            .toList();
    for (int i = 0; i < ghostEffectCards.length; i++) {
      ghostEffectCards[i].position = finalCardPosition[i];
      ghostEffectCards[i].opacity = 0.2;
    }
    notifyListeners();
    for (var card in movingCards) {
      Future.delayed(const Duration(milliseconds: 110), () {
        card.position = startCardPosition[winnerIndex];
        card.opacity = 0.0;
        notifyListeners();
      });
    }
    Future.delayed(const Duration(milliseconds: 700), () {
      movingCards.clear();
      isReversing = false;
      hasPlayedCard=false;
      ghostEffectCards.clear();
      notifyListeners();
    });
    print("reverseAnimationWinnerIndex complete");
  }

  void animateOpponentCardDrop(GameServiceViewModel gameService) async {
    print("animateOpponentCardDrop start");
    final disCards = gameService.activeGame?['disCart_Card'] ?? [];
    final rawPlayers = gameService.activeGame?[GameServices.playerDetails] ?? [];
    if (disCards.isEmpty || rawPlayers.isEmpty) return;
    final lastTrick = disCards.last;
    final playedCards = lastTrick['played_card'] ?? [];
    if (playedCards.isEmpty) return;
    print("BBBBB");
    final playerId = playedCards.last[GameServices.playerId];
    final imagePath = playedCards.last['dis_Card']?['cardImage'];
    if (playerId == null || imagePath == null) return;
    print("ccccc");
    final uiIndex = gameService.getUIIndexFromPlayerId(playerId);
    print("animateOpponentCardDrop ui Index :$uiIndex");
    if (uiIndex == -1) return;
    startSingleAnimation(
      imagePath: imagePath,
      startOffset: startCardPosition[uiIndex],
      endOffset: finalCardPosition[uiIndex],
    );
  }
  bool hasPlayedCard = false;
  void playUserCard(GameServiceViewModel gameService, int index) {
    if (hasPlayedCard) return;
    debugPrint("Play user card ");
    hasPlayedCard = true;
    debugPrint("Play user card ");
    final selectedCard = bottomCardImages[index];
    startSingleAnimation(
      imagePath: selectedCard.cardImage,
      startOffset: Offset(screenWidth * 0.4, screenHeight * 0.6),
      endOffset: Offset(screenWidth * 0.45, screenHeight * 0.42),
    );

    final cardData = {
      "cardId": selectedCard.cardId,
      "colourId": selectedCard.colourId,
      "cardImage": selectedCard.cardImage,
    };
    gameService.stopTimerPlayerTurn();
    gameService.playCardTrickUpdate(this, card: cardData).then((v) {
      bottomCardImages.removeAt(index);
      positions.removeAt(index);
      isFlipped.removeAt(index);
      positions.clear();
      for (int i = 0; i < bottomCardImages.length; i++) {
        positions.add(getCardPosition(i));
      }
      // isHighlighted.removeAt(index);
      notifyListeners();
    });
  }

  void playLowestCardAutomatically(GameServiceViewModel gameService) {
    if (gameService.activeGame![GameServices.currentTimerLeft] >0 &&
        gameService.activeGame![GameServices.timerIsActive] == true) {
      return;
    }

    print("🕒 Auto-playing lowest valid card...");

    int? selectedIndex;
    int? lowestCardId;
    for (int i = 0; i < bottomCardImages.length; i++) {
      final card = bottomCardImages[i];
      if (card.isHighlighted) {
        if (lowestCardId == null || card.cardId < lowestCardId) {
          lowestCardId = card.cardId;
          selectedIndex = i;
        }
      }
    }

    if (selectedIndex != null) {
      print("✅ Auto-playing card index: $selectedIndex, cardId: $lowestCardId");
      playUserCard(gameService, selectedIndex);
    } else {
      print("⚠️ No highlighted card found to auto-play.");
    }
  }

  /// active player play Card/// distribute Card
  void cardAndPlayerPositionStartAndEnd(int player) {
    _noOfPlayerJoin = 0;
    finalCardPosition.clear();
    startCardPosition.clear();
    setNoOfPlayer(player);
    //Id 0 is bottom player this a user player
    startCardPosition.add(Offset(screenWidth * 0.4, screenHeight * 0.6));
    finalCardPosition.add(Offset(screenWidth * 0.45, screenHeight * 0.42));
    // Id 1 top user
    // if player 4 then add this list
    if (player >= 2) {
      startCardPosition.add(Offset(screenWidth * 0.4, screenHeight * 0.07));
      finalCardPosition.add(Offset(screenWidth * 0.45, screenHeight * 0.34));
    }
    if (player >= 4) {
      // id 2 left user
      startCardPosition.add(Offset(screenWidth * 0.02, screenHeight * 0.35));
      finalCardPosition.add(Offset(screenWidth * 0.33, screenHeight * 0.38));
      // ID 3 → Right
      startCardPosition.add(Offset(screenWidth * 0.8, screenHeight * 0.35));
      finalCardPosition.add(Offset(screenWidth * 0.57, screenHeight * 0.38));
    }
  }

  List<String> playerImg = [
    Assets.imagePerson6,
    Assets.imagesBp6,
    Assets.imagesBp7,
    Assets.imagesBp8,
  ];
  List<String> personFilterList = [
    "All",
    "👤 2P",
    "👤 4P",
  ];
  List<Color> playerColors = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.orange,
  ];
  double selectedEntryAmount = 0.0;
  double winningAmount = 0.0;
  void setEntryAmount(double amount,double winningA) {
    selectedEntryAmount = amount;
    winningAmount=winningA;
    notifyListeners();
  }
  bool isProcessing = false;
  Future<void>handelRoomCreationWalletAmountDeduct(BuildContext context ,Map<String,dynamic> table)async{
    if (isProcessing) return;
    isProcessing = true;
    final game = Provider.of<GameServiceViewModel>(context, listen: false);
    final double entry = double.tryParse(table["entry"].toString()) ?? 0;
     setNoOfPlayer(table["players"]);
    setEntryAmount(entry, table["winAmount"]);
    final walletSuccess = await game.updateWalletAmount(true, entry);
    if (!walletSuccess) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("❌ Insufficient Balance")),
      );
      return;
    }
    final roomSuccess = await game.findCreateGameRoom(this);
    if(roomSuccess){
      Navigator.push(context, MaterialPageRoute(builder: (context) => WettingScreen()),);
    }else{
      await game.updateWalletAmount(false, entry);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("❌ Failed to join room. Please try again.")),
      );
    }
    isProcessing = false;
  }

  int selectedFilterIndex = 0;
  List<Map<String, dynamic>> tableDataList = [
    {"entry": 3.0, "winX": 2.0, "winAmount": 6.0, "rounds": 2, "players": 2},
    {"entry": 5.0, "winX": 2.3, "winAmount": 11.5, "rounds": 2, "players": 4},
    {"entry": 5.0, "winX": 2.2, "winAmount": 11.0, "rounds": 2, "players": 2},
    {"entry": 6.0, "winX": 1.8, "winAmount": 10.8, "rounds": 2, "players": 2},
    {"entry": 10.0, "winX": 2.5, "winAmount": 25.0, "rounds": 2, "players": 2},
    {"entry": 3.0, "winX": 2.0, "winAmount": 6.0, "rounds": 2, "players": 4},


  ];
  List<Map<String, dynamic>> get filteredTableData {
    if (selectedFilterIndex == 1) {
      return tableDataList.where((e) => e["players"] == 2).toList();
    } else if (selectedFilterIndex == 2) {
      return tableDataList.where((e) => e["players"] == 4).toList();
    } else {
      return tableDataList;
    }
  }
  void setFilter(int index) {
    selectedFilterIndex = index;
    notifyListeners();
  }
  bool _isGameLoading = true;
  bool get isGameLoading => _isGameLoading;

  void setGameLoading(bool value) {
    _isGameLoading = value;
    notifyListeners();
  }

  void highlightValidCardsFromLeadSui(
    List<dynamic> disCardCard,
    String currentPlayerId,
  ) {
    print('highlightValidCardsFromLeadSui');
    const int trumpColourId = 4;
    for (var card in bottomCardImages) {
      card.isHighlighted = false;
    }
    if (disCardCard.isEmpty ||
        disCardCard.last['played_card'].isEmpty ||
        disCardCard.last['winner_id'] == currentPlayerId) {
      for (var card in bottomCardImages) {
        card.isHighlighted = true;
      }
      notifyListeners();
      return;
    }
    final lastTrick = disCardCard.last;
    final playedCards = List<Map<String, dynamic>>.from(
      lastTrick['played_card'],
    );
    final leadCardMap = playedCards.first['dis_Card'];

    if (leadCardMap == null || !leadCardMap.containsKey('colourId')) {
      for (var card in bottomCardImages) {
        card.isHighlighted = true;
      }
      notifyListeners();
      return;
    }
    print('highlightValidCardsFromLeadSui1');

    final int leadSuit = leadCardMap['colourId'];

    bool hasLeadSuit = bottomCardImages.any(
      (card) => card.colourId == leadSuit,
    );
    bool hasTrumpSuit = bottomCardImages.any(
      (card) => card.colourId == trumpColourId,
    );
    for (var card in bottomCardImages) {
      if (hasLeadSuit && card.colourId == leadSuit) {
        card.isHighlighted = true;
      } else if (!hasLeadSuit &&
          hasTrumpSuit &&
          card.colourId == trumpColourId) {
        card.isHighlighted = true;
      } else if (!hasLeadSuit && !hasTrumpSuit) {
        card.isHighlighted = true;
      }
    }
    print('highlightValidCardsFromLeadSui2');

    notifyListeners();
  }



}

class CardImageList {
  final int? id;
  final int cardId;
  final int colourId;
  final String cardImage;
  bool isHighlighted;

  CardImageList({
    this.id,
    this.isHighlighted = false,
    required this.cardId,
    required this.colourId,
    required this.cardImage,
  });
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "cardId": cardId,
      "colourId": colourId,
      "cardImage": cardImage,
    };
  }
}

class CardData {
  String imagePath;
  Offset position;
  double? opacity;
  double? ghostCard;

  CardData({
    required this.imagePath,
    required this.position,
    this.opacity = 1.0,
    this.ghostCard = 0.0,
  });
  CardData copyWith({String? imagePath, Offset? position}) {
    return CardData(
      imagePath: imagePath ?? this.imagePath,
      position: position ?? this.position,
    );
  }
}
