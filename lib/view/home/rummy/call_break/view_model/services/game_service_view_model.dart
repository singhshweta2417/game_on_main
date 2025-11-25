import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/res/view_model/profile_view_model.dart';
import 'package:game_on/view/home/rummy/call_break/firebase_service/game_services.dart';
import 'package:game_on/view/home/rummy/call_break/view/controller/card_controller.dart';
import 'package:provider/provider.dart';

class GameServiceViewModel extends ChangeNotifier {
  /// 1-> init
  /// 2-> player joined room closed// start card distribution
  /// 3-> card distributed and updated to firebase// thorw card animation.
  /// 4-> all player bid select
  /// 5->  one round complete
  /// 6-> game Over winner announce add winner amount
  final GameServices _gameService = GameServices();
  int gameType = 1;
  String? roomCode;
  Map<String, dynamic>? activeGame = {};
  dynamic currentUser;
  String? _userId;
  String? get userId => _userId;
  void setUserId(String v) {
    _userId = v;
    notifyListeners();
  }


  Future<bool> findCreateGameRoom(CardController cardCon) async {
    final profileViewModel = ProfileViewModel();
    currentUser = {
      GameServices.playerId: profileViewModel.userId.toString(),
      GameServices.playerName: profileViewModel.userName.toString(),
      GameServices.playerImage: Assets.imagesBp6,
      GameServices.handCard: [],
    };
     Map<String, dynamic> gameTyp = {
      GameServices.playerCount: cardCon.noOfPlayerJoin,
      GameServices.joiningAmount: cardCon.selectedEntryAmount,
       GameServices.winningAmount: cardCon.winningAmount,
      GameServices.gameType: 1,
      GameServices.roundLimit: 2,
    };
    try{
      final availableRooms = await _gameService.getActiveGameRoom(1,  cardCon.noOfPlayerJoin,cardCon.selectedEntryAmount);
      debugPrint("Available Room: $availableRooms");
      if (availableRooms != null) {
        final players = availableRooms['data'][GameServices.playerDetails];
        bool alreadyExists = players.any((p) => p[GameServices.playerId] == currentUser[GameServices.playerId],);
        if (!alreadyExists) {
          if (players.length == cardCon.noOfPlayerJoin - 1) {
            debugPrint("Last player (${currentUser[GameServices.playerName]}) joining the room");
            players.add(currentUser);
            await _gameService.addPlayerToGameRoom(availableRooms['id'], players, false, status: 2,);
            roomCode = availableRooms['id'];
            listenToGameRoom(availableRooms['id'], cardCon);
            await Future.delayed(const Duration(milliseconds: 1200));
            print("distrubutionsCardFunction");
            distributeCardPlayer(cardCon.cardsList);
          } else {
            debugPrint("Intermediate player (${currentUser[GameServices.playerName]}) joining");
            players.add(currentUser);
            await _gameService.addPlayerToGameRoom(availableRooms['id'], players, true,);
            roomCode = availableRooms['id'];
            listenToGameRoom(availableRooms['id'], cardCon);
          }
        } else {
          debugPrint("Player already joined before: ${currentUser[GameServices.playerName]}");
          roomCode = availableRooms['id'];
          listenToGameRoom(availableRooms['id'], cardCon);
        }
      } else {
        debugPrint("Creating new room with player: ${currentUser[GameServices.playerName]}");
        String? newRoomId = await _gameService.createNewRoom(gameTyp, currentUser);
        if (newRoomId != null) {
          listenToGameRoom(newRoomId, cardCon);
        } else {
          return false;
        }
      }
      notifyListeners();
      return true;

    }catch(e){
      debugPrint("Error in findCreateGameRoom: $e");
      return false;
    }


  }

  Future<void> distributeCardPlayer(List<CardImageList> imageList) async {
    final List<dynamic>? players = activeGame?[GameServices.playerDetails];
    if (players == null || players.isEmpty) return;
    List<CardImageList> deck = [...imageList];
    deck.shuffle();
    List<CardImageList> trumpCards = deck.where((card) => card.colourId == 4).toList();
    deck.removeWhere((card) => card.colourId == 4);
    for (var player in players) {
      player[GameServices.handCard] = [];
      for (int i = 0; i < 3 && trumpCards.isNotEmpty; i++) {
        var card = trumpCards.removeLast();
        player[GameServices.handCard].add(card.toJson());
      }
    }
    deck.addAll(trumpCards);
    deck.shuffle();
    for (var player in players) {
      while (player[GameServices.handCard].length < 13 && deck.isNotEmpty) {
        var card = deck.removeLast();
        player[GameServices.handCard].add(card.toJson());
      }
    }

    debugPrint("Assigned cards: $players");
    await _gameService.addPlayerToGameRoom(roomCode!, players, false, status: 3);
  }

  /// play card each player then winner and score calculation and winner calculation which card more power full/// start
  Future<void> playCardTrickUpdate(CardController cardCon, {required Map<String, dynamic> card,
  }) async
  {
    final players = activeGame?[GameServices.playerDetails] ?? [];
    if (players.isEmpty) return;
    final currentTurn = activeGame?[GameServices.currentTurn] ?? 0;
    final currentPlayerId = players[currentTurn][GameServices.playerId];
    List<dynamic> disCart = activeGame?[GameServices.disCartCard] ?? [];
    print("disCart$disCart");
    disCart = addCardToCurrentTrick(disCart, currentPlayerId, card);
    print("dis$disCart");
    if ((disCart.last["played_card"] as List).length == players.length) {
      await processCompleteTrick(disCart, players, cardCon);
    } else {
      await moveToNextTurn(currentTurn, players, disCart, cardCon);
    }
    notifyListeners();
  }

  List<dynamic> addCardToCurrentTrick(
    List<dynamic> disCart,
    String playerId,
    Map<String, dynamic> card,
  )
  {
    final newPlay = {"player_id": playerId, "dis_Card": card};
    if (disCart.isEmpty || (disCart.last["played_card"] as List).length == activeGame?[GameServices.playerDetails].length) {
      disCart.add({
        "played_card": [newPlay],
        "winner_id": null,
      });
    } else {(disCart.last["played_card"] as List).add(newPlay);}
    return disCart;
  }

  Future<void> processCompleteTrick(
    List<dynamic> disCart,
    List players,
    CardController cardCon,
  ) async
  {
    final playedCards = disCart.last["played_card"];
    final winnerId = await getTrickWinner(playedCards);
    final winnerIndex = players.indexWhere((p) => p[GameServices.playerId] == winnerId,);
    final playerStats = Map<String, dynamic>.from(
      activeGame?["player_stats"] ?? {},
    );
    final winnerStats = Map<String, dynamic>.from(playerStats[winnerId] ?? {});
    final int prevWins = winnerStats["round_wins"] ?? 0;
    final int newWins = prevWins + 1;
    disCart.last["winner_id"] = winnerId;
    await _gameService.updatePlayedTrick(activeGame?[GameServices.roomId], {
      GameServices.currentTurn: winnerIndex,
      GameServices.currentTurnPlayerId: winnerId,
      GameServices.disCartCard: disCart,
      GameServices.currentTimerLeft: 20,
      GameServices.timerIsActive: false,
      "animation_flag": true,
      "player_stats.$winnerId.round_wins": newWins,
      // "player_stats.$winnerId.total_score": 0,
    });
    print("🎯 Trick complete. Winner: $winnerId, Score updated:");
    final int totalTricks = (players.first[GameServices.handCard] as List).length;
    int currentRound = activeGame?[GameServices.currentRound] ?? 1;
    int maxRound = activeGame?[GameServices.gameInfo][GameServices.roundLimit] ?? 1;
    if (disCart.length == totalTricks) {
      final Map<String, dynamic> totalScoreUpdate = {};
      for (var player in players) {
        final playerId = player[GameServices.playerId];
        final stats = Map<String, dynamic>.from(playerStats[playerId] ?? {});
        final double prevTotal = stats[GameServices.totalScore]?.toDouble() ?? 0;
        final double score = calculateScorePlayerRoundWin(
          bid: stats[GameServices.bid],
          wins: stats[GameServices.roundWins],
        );
        totalScoreUpdate["player_stats.$playerId.score"] = score;
        totalScoreUpdate["player_stats.$playerId.total_score"] = score + prevTotal;
      }
      if (currentRound < maxRound) {
        totalScoreUpdate[GameServices.gameStatus] = 5;
        await _gameService.updatePlayedTrick(
          activeGame?[GameServices.roomId],
          totalScoreUpdate,
        );
      } else {
        totalScoreUpdate[GameServices.gameStatus] = 6;
        await _gameService.updatePlayedTrick(
          activeGame?[GameServices.roomId],
          totalScoreUpdate,
        );
      }
    }
  }

  double calculateScorePlayerRoundWin({required int bid, required int wins}) {
    if (wins < bid) return -bid.toDouble();
    if (wins == bid) return bid.toDouble();
    return bid + ((wins - bid) * 0.1);
  }

  Future<String> getTrickWinner(List<dynamic> playedCards) async {
    if (playedCards.isEmpty) return "";
    final leadSuit = playedCards.first["dis_Card"]["colourId"];
    const trumpSuit = 4;
    Map<String, dynamic>? winningCard;
    int highestRank = -1;
    final trumpCards =
        playedCards
            .where((play) => play["dis_Card"]["colourId"] == trumpSuit)
            .toList();
    if (trumpCards.isNotEmpty) {
      for (var play in trumpCards) {
        int rank = play["dis_Card"]["cardId"];
        if (rank > highestRank) {
          highestRank = rank;
          winningCard = play;
        }
      }
    } else {
      for (var play in playedCards) {
        if (play["dis_Card"]["colourId"] == leadSuit) {
          int rank = play["dis_Card"]["cardId"];
          if (rank > highestRank) {
            highestRank = rank;
            winningCard = play;
          }
        }
      }
    }

    return winningCard?["player_id"] ?? "";
  }

  Future<void> moveToNextTurn(
    int currentTurn,
    List players,
    List<dynamic> disCart,
    CardController cardCon,
  ) async
  {
    final nextIndex = (currentTurn + 1) % players.length;
    final nextPlayerId = players[nextIndex][GameServices.playerId];
    await _gameService.updatePlayedTrick(activeGame?[GameServices.roomId], {
      GameServices.currentTurn: nextIndex,
      GameServices.currentTurnPlayerId: nextPlayerId,
      GameServices.disCartCard: disCart,
      GameServices.currentTimerLeft: 20,
      GameServices.timerIsActive: false,
      GameServices.currentTurnStartTime:
          DateTime.now().toUtc().millisecondsSinceEpoch,
      "animation_flag": true,
    });
    print("👉 Next turn: $nextPlayerId");
  }
  int localCurrentRound = 1;
  Future<void> restartGameNextRound(CardController cardCon) async {
     final roomId = activeGame?[GameServices.roomId];
     localCurrentRound += 1;
     final Map<String, dynamic> resetPayload = {
      GameServices.disCartCard: [],
      GameServices.gameStatus: 2,
      GameServices.currentRound:localCurrentRound,
    };
    final playerStats = Map<String, dynamic>.from(
      activeGame?[GameServices.playerStats] ?? {},
    );
    for (final playerId in playerStats.keys) {
      resetPayload["player_stats.$playerId.bid"] = 0;
      resetPayload["player_stats.$playerId.score"] = 0;
      resetPayload["player_stats.$playerId.round_wins"] = 0;
      resetPayload["timer_active"] = false;
      resetPayload["current_timer_left"] = 20;

    }
    await _gameService.updatePlayedTrick(roomId, resetPayload);
    cardCon.restartGameAllData();
    isShuffleAnimationStart = false;
    _hasBidSubmitted = false;
    sortedPlayersData.clear();
      _bidTimer?.cancel();
      _winnerTimer?.cancel();
      _progressBid = 0.0;
      _remainingSeconds = 8;
     stopTimerPlayerTurn();
     distributeCardPlayer(cardCon.cardsList);
    debugPrint(
      "🔁 Game restarted for next round. Bids and round wins cleared.",
    );

    notifyListeners();
  }

  bool isShuffleAnimationStart = false;
  void handleDisCardAnimation(CardController cardCon) async {
    print("handleDisCardAnimation enter");
    final disCards = activeGame?['disCart_Card'] ?? [];
    final totalPlayers = activeGame?[GameServices.playerDetails]?.length ?? 0;
    if (disCards.isEmpty || totalPlayers == 0) return;
    if (!cardCon.isReversing) {
      print("handleDisCardAnimation enter1");
      cardCon.animateOpponentCardDrop(this);
    }
    final lastTrick = disCards.last;
    final playedCards = lastTrick['played_card'] ?? [];
    if (playedCards.length == totalPlayers) {
      Future.delayed(const Duration(milliseconds: 800), () {
        final winnerId = lastTrick['winner_id'];
        if (winnerId != null) {
          final winnerUIIndex = getUIIndexFromPlayerId(winnerId.toString());
          if (winnerUIIndex != -1) {
            cardCon.reverseAnimationWinnerIndex(winnerUIIndex);
          }
        }
      });
    }
    _gameService.updatePlayedTrick(activeGame?["room_id"], {
      "animation_flag": false,
    });
  }

  void handleTurnHighlight(CardController cardCon) {
    if (cardCon.bottomCardImages.isEmpty) {
      print("🚫 Cards not ready yet. Skipping highlight...");
      return;
    }
    final currentTurnPlayerId = activeGame?[GameServices.currentTurnPlayerId];
    final disCardCard = List.from(activeGame?[GameServices.disCartCard] ?? []);
    if (currentTurnPlayerId == userId) {
      print("🔔 My Turn → Highlight Valid Cards");
      cardCon.highlightValidCardsFromLeadSui(disCardCard, userId!);
    } else {
      print("🛑 Not My Turn → Clear Highlights");
      for (var card in cardCon.bottomCardImages) {
        card.isHighlighted = false;
      }
      notifyListeners();
    }
  }

  void listenToGameRoom(String roomCod, CardController cardCon) async {
    _gameService.listenToGameRoom(roomCod, (gameData) {
      if (gameData != null) {
        activeGame = gameData;
        roomCode = roomCod;
        if (gameData[GameServices.gameStatus] == 4) {
          if (gameData[GameServices.disCartCard].isNotEmpty &&
              gameData["animation_flag"] == true) {
            handleDisCardAnimation(cardCon);
          }
          if (userId.toString().trim() ==
                  gameData[GameServices.currentTurnPlayerId] &&
              !(gameData[GameServices.timerIsActive] ?? false)) {
            print("startTimerPlayerTurn");
            Future.delayed(const Duration(milliseconds: 1200), () {
              print("startTimerPlayerTurn");
              startTimerPlayerTurn(() {
                cardCon.playLowestCardAutomatically(this);
              });
              handleTurnHighlight(cardCon);
            });
          }
        }
        if (gameData[GameServices.gameStatus] == 3 &&
            !isShuffleAnimationStart) {
          isShuffleAnimationStart = true;
          print("${gameData[GameServices.gameStatus]}");
          Future.delayed(const Duration(seconds: 3), () {
            cardCon.startShuffleAnimation(gameData[GameServices.playerDetails]);
          });
        }
        notifyListeners();
      } else {
        debugPrint("Game data null");
      }
    });
  }
  Timer? _turnTimer;
  Future<void> startTimerPlayerTurn(VoidCallback onTimeout) async {
    stopTimerPlayerTurn();
    _gameService.updatePlayedTrick(activeGame?["room_id"], {
      GameServices.currentTimerLeft: 20,
      GameServices.timerIsActive: true,
    });
    _turnTimer = Timer.periodic(const Duration(seconds: 1), (t) async {
      int currentTime = activeGame?[GameServices.currentTimerLeft];
      if (currentTime > 0) {
        await _gameService.updatePlayedTrick(activeGame?["room_id"], {
          GameServices.currentTimerLeft: currentTime - 1,
        });
        // currentTime--;
      } else {
        await _gameService.updatePlayedTrick(activeGame?["room_id"], {
          GameServices.currentTimerLeft: 0,
        });
        if (activeGame?[GameServices.timerIsActive] == true ) {
          onTimeout();
        }
        stopTimerPlayerTurn();
      }
    });
  }

  void stopTimerPlayerTurn() {
    if (_turnTimer != null) {
      _turnTimer?.cancel();
      _turnTimer = null;
      debugPrint('⏹ Timer Stopped because player played a move.');
      notifyListeners();
    }
  }

  int getPlayerIndexById() {
    final playerDetails = activeGame?[GameServices.playerDetails];
    if (playerDetails == null) return 0;

    final index = playerDetails.indexWhere(
          (p) => p['player_id'].toString().trim() == userId.toString().trim(),
    );
    return index >= 0 ? index : 0;
  }

  int getUIIndexFromPlayerId(String targetPlayerId) {
    final players = activeGame?[GameServices.playerDetails] ?? [];
    final total = players.length;
    final myIndex = getPlayerIndexById();

    final actualIndex = players.indexWhere(
          (p) => p['player_id'].toString().trim() == targetPlayerId.toString().trim(),
    );

    if (actualIndex == -1) return -1;

    return (actualIndex - myIndex + total) % total;
  }

  List<Map<String, dynamic>> get uiOrderedPlayers {
    final players = activeGame?[GameServices.playerDetails] ?? [];
    final myIndex = getPlayerIndexById();

    return List.generate(players.length, (i) {
      final relativeIndex = (i + myIndex) % players.length;
      return players[relativeIndex];
    });
  }

  bool _hasBidSubmitted = false;
  void confirmBidSelection() async {
    if (_hasBidSubmitted) return;
    final stats = activeGame?[GameServices.playerStats] ?? {};
    final players = activeGame?[GameServices.playerDetails] ?? [];
    _hasBidSubmitted = true;
    final Map<String, dynamic> updateData = {
      "player_stats.$_userId.bid": _selectedBid+1,
      "player_stats.$_userId.round_wins": 0,
    };

    bool allPlayersSelectedBid = true;
    for (var player in players) {
      var playerId = player['player_id'].toString();
      if (playerId == _userId) continue;
      if ((stats[playerId]?['bid'] ?? 0) == 0) {
        allPlayersSelectedBid = false;
        break;
      }
    }

    if (allPlayersSelectedBid) {
      updateData[GameServices.gameStatus] = 4; // Sabne bid kar diya
    }

    await _gameService.updatePlayedTrick(activeGame?["room_id"], updateData);
  }

  double walletAmount=0.0;
  void setWalletAmount(double v){
      walletAmount =v;
    notifyListeners();
  }

  Future<void> refreshWalletAmount() async {
    final doc = await FirebaseFirestore.instance.collection("user_table").doc(userId.toString().trim()).get();
    final wallet = (doc.data()?["wallet_amount"] ?? 0) as num;
    setWalletAmount(wallet.toDouble());
  }
   Future<bool> updateWalletAmount (bool isDeduct,double joinAmount)async{

    final updatedAmount = isDeduct ? walletAmount - joinAmount : walletAmount + joinAmount;
    if(updatedAmount< 0){
     debugPrint("Insufficient Balance");
      return false;
    }
      setWalletAmount(updatedAmount);
    try {
      await FirebaseFirestore.instance.collection("user_table").doc(userId).update({"wallet_amount": updatedAmount});
      return true;
    } catch (e) {
      debugPrint("Failed to update wallet: $e");
      return false;
    }
  }
  /// round winner sorted data according to total_score descending order
  List<dynamic> sortedPlayersData = [];

  void loadWinnerData() {
    final playerDetails = activeGame?[GameServices.playerDetails];
    final statsMap = Map<String, dynamic>.from(
      activeGame?['player_stats'] ?? {},
    );
    sortedPlayersData =
        playerDetails.map((player) {
            final pid = player['player_id'] as String;
            final score = (statsMap[pid]?['score'] ?? 0) as num;
            final totalScore = (statsMap[pid]?['total_score'] ?? 0) as num;
            return {
              GameServices.playerId: pid,
              GameServices.playerName: player[GameServices.playerName],
              GameServices.playerImage: player[GameServices.playerImage],
              "score": score,
              "total_score":totalScore,
            };
          }).toList()
          ..sort(
            (a, b) => (b[GameServices.totalScore] as double).compareTo(
              a[GameServices.totalScore] as double,
            ),
          );
    notifyListeners();
  }

  int _selectedBid = 1;
  int get selectedBid => _selectedBid;
  void setSelectedBid(int v) {
    _selectedBid = v;
    notifyListeners();
  }

  Timer? _bidTimer;
  double _progressBid = 0.0;
  int _remainingSeconds = 12;

  double get progressBid => _progressBid;
  int get remainingSeconds => _remainingSeconds;

  void startBidTimer(context) {
    _progressBid = 0.0;
    _remainingSeconds = 12;
    notifyListeners();
    _bidTimer?.cancel();
    _bidTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      _progressBid += 0.0125;
      if (_progressBid >= 1.0) {
        _progressBid = 1.0;
        confirmBidSelection();
        Navigator.pop(context);
        timer.cancel();
      }
      if (_remainingSeconds > 0 && _progressBid % 0.125 < 0.0125) {
        _remainingSeconds--;
      }
      notifyListeners();
    });
  }

  void stopBidTimer() {
    _bidTimer?.cancel();
    _progressBid = 0.0;
    _remainingSeconds = 8;
    notifyListeners();
  }

  int _winnerCountdown = 15;
  int get winnerCountdown => _winnerCountdown;

  Timer? _winnerTimer;
  void startWinnerTimer(context) {
    debugPrint("⏳ Winner Timer Started...");
    final cardCon = Provider.of<CardController>(context, listen: false);
    _winnerCountdown = 15;
    notifyListeners();
    _winnerTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_winnerCountdown > 0) {
        _winnerCountdown--;
        notifyListeners();
      } else {
        t.cancel();
        restartGameNextRound(cardCon);
      }
    });
  }

  void stopListeningToGameRoom() {
    _gameService.cancelGameRoomListener();
  }

  void resetGameVariables(CardController cardCon) {
    _hasBidSubmitted = false;
    _selectedBid = 1;
    _progressBid = 0.0;
    _remainingSeconds = 12;
    _winnerCountdown = 7;
     stopTimerPlayerTurn();
    _bidTimer?.cancel();
    sortedPlayersData.clear();
    isShuffleAnimationStart = false;
    localCurrentRound = 1;
    cardCon.clearAllVariable();
    gameType = 1;
    roomCode = null;
    activeGame = {};
    currentUser = null;
    _gameService.cancelGameRoomListener();
    notifyListeners();
  }
  @override
  void dispose() {
    stopListeningToGameRoom();
    _winnerCountdown = 0;
    _winnerTimer?.cancel();
    _bidTimer?.cancel();
    _turnTimer?.cancel();
    super.dispose();
  }
}
