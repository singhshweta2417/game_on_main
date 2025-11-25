import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';

class GameServices {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static const String gameTable = "game_table";
  static const String gameRoom = "game_room";
  static const String playerCount = "player_count";
  static const String joiningAmount = "joining_amount";
  static const String gameType = "game_type";
  static const String gameInfo = "game_info";
  static const String playerDetails = "player_details";
  static const String playerId = "player_id";
  static const String playerName = "player_name";
  static const String playerImage = "player_image";
  static const String isRoomActive = "isActive";
  static const String handCard = "hand_card";
  static const String currentTurn = "current_turn";
  static const String currentTurnPlayerId = "current_turn_player_id";
  static const String gameStatus = "game_status";
  static const String positionPlayerTurn = "position_player_turn";
  static const String totalScore = "total_score";
  static const String bid = "bid";
  static const String roundWins = "round_wins";
  static const String roomId = "room_id";
  static const String playerStats = "player_stats";
  // static const String playedTrick = "played_tricks";
  static const String disCartCard = "disCart_Card";
  static const String currentRound= "current_round";
  static const String roundLimit= "round_limit";
  static const String currentTurnStartTime= "current_turn_start_time";
  static const String currentTimerLeft= "current_timer_left";
  static const String timerIsActive = "timer_active";
  static const String winningAmount = "winning_amount";



  Future<dynamic> createNewRoom(dynamic gameTyp, dynamic player) async {
    final roomCode = DateTime.now().millisecondsSinceEpoch.toString();
    print("Room created: $roomCode with player: ${player[playerName]}");
    await _firestore.collection(gameTable).doc(roomCode).set({
      gameInfo: gameTyp,
      isRoomActive: true,
      currentTurn: 0,
      currentRound:1,
      currentTurnStartTime:0,
      currentTimerLeft:0,
      timerIsActive:false,
      gameStatus:0,
      currentTurnPlayerId: player[playerId],
      roomId:roomCode,
      playerDetails: [player],
      playerStats:{},
      disCartCard:[]
    });
    return roomCode;
  }

  Future<void> addPlayerToGameRoom(String roomCode, dynamic players, bool roomActive,
      {int? status}) async {
    print("Player added: ${players.last[playerName]} to room: $roomCode");
    await _firestore.collection(gameTable).doc(roomCode).update({
      playerDetails: players,
      isRoomActive: roomActive,
      if (status != null) gameStatus: status,
    });
  }

  Future<Map<String, dynamic>?> getActiveGameRoom(int gameTyp, int playerCont,double joiningAmount) async {
    try {
      QuerySnapshot getData =
          await _firestore
              .collection(gameTable)
              .where('game_info.game_type', isEqualTo: gameTyp)
              .where('game_info.player_count', isEqualTo:  playerCont)
              .where('game_info.joining_amount', isEqualTo:  joiningAmount)
              // .where('game_info.player_count', isGreaterThan: 3) // firebase not provide comprision function  to without save index
              .where("isActive", isEqualTo: true)
              .limit(1)
              .get();

      if (getData.docs.isNotEmpty) {
        var doc = getData.docs.first;
        print("Fetched Room ID: ${doc.id}, Data: ${doc.data()}");
        return {"id": doc.id, "data": doc.data()};
      }
      return null;
    } catch (e) {
      debugPrint("Error in getActiveGameRoom: $e");
      return null;
    }
  }

  Future<void> markGameAsFull(String gameId) async {
    await _firestore.collection(gameTable).doc(gameId).update({
      isRoomActive: false,
    });
  }

  Future<void> updateTurn(String gameId, int nextIndex, String nextPlayerId,) async {
    await _firestore.collection(gameTable).doc(gameId).update({
      currentTurn: nextIndex,
      currentTurnPlayerId: nextPlayerId,
    });
  }
  Future<void> isGameStartUpdateStatus(gameId,int gameStatus) async {
    await _firestore.collection(gameTable).doc(gameId).update({
      gameStatus:gameStatus
    });
  }

  StreamSubscription<DocumentSnapshot>? _roomSubscription;
  Future<void> listenToGameRoom(String roomCode,Function(Map<String, dynamic>?) onGameUpdate)async{
    cancelGameRoomListener();
  _roomSubscription=  _firestore.collection(gameTable).doc(roomCode).snapshots().listen((snapshot){
    if(snapshot.exists){
    onGameUpdate(snapshot.data());
    }else{
      onGameUpdate(null);
    }
    });
  }

  Future<void> updatePlayedTrick(gameId,dynamic playedTrick)async{
    await _firestore.collection(gameTable).doc(gameId).update(
    // playedTrick:FieldValue.arrayUnion([playedTrick])
      playedTrick
    );
  }


  void cancelGameRoomListener() {
    _roomSubscription?.cancel();
    _roomSubscription = null;
  }

}
