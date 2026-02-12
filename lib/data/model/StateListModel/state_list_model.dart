class StateListModel {
  bool? status;
  List<StateList>? data;
  String? message;

  StateListModel({this.status, this.data, this.message});

  StateListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = List<StateList>.from(json['data'].map((v) => StateList.fromJson(v)));
    }
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final dataMap = <String, dynamic>{};
    dataMap['status'] = status;
    if (data != null) {
      dataMap['data'] = data!.map((v) => v.toJson()).toList();
    }
    dataMap['message'] = message;
    return dataMap;
  }
}

class StateList {
  String? id;
  String? stateName;

  StateList({this.id, this.stateName});

  StateList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    stateName = json['state_name'];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'state_name': stateName,
    };
  }
}
