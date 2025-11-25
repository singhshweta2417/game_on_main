class GameOnResultHistory {
  bool? success;
  String? message;
  List<Data>? data;

  GameOnResultHistory({this.success, this.message, this.data});

  GameOnResultHistory.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? id;
  int? gameId;
  int? gamesNo;
  String? number;
  int? status;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.id,
        this.gameId,
        this.gamesNo,
        this.number,
        this.status,
        this.createdAt,
        this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    gameId = json['game_id'];
    gamesNo = json['games_no'];
    number = json['number'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['game_id'] = gameId;
    data['games_no'] = gamesNo;
    data['number'] = number;
    data['status'] = status;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
