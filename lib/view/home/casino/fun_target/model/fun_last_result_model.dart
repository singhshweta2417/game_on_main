class FunLastResultModel {
  String? message;
  int? status;
  List<Data>? data;

  FunLastResultModel({this.message, this.status, this.data});

  FunLastResultModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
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
  int? number;
  int? status;
  String? time;
  int? index;

  Data(
      {this.id,
        this.gameId,
        this.gamesNo,
        this.number,
        this.status,
        this.time,
        this.index});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    gameId = json['game_id'];
    gamesNo = json['games_no'];
    number = json['number'];
    status = json['status'];
    time = json['time'];
    index = json['index'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['game_id'] = gameId;
    data['games_no'] = gamesNo;
    data['number'] = number;
    data['status'] = status;
    data['time'] = time;
    data['index'] = index;
    return data;
  }
}
