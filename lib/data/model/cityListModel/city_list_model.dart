class CityListModel {
  final bool? status;
  final List<CityList>? data;
  final String? message;

  CityListModel({this.status, this.data, this.message});

  factory CityListModel.fromJson(Map<String, dynamic> json) {
    return CityListModel(
      status: json['status'],
      data: json['data'] != null
          ? List<CityList>.from(json['data'].map((x) => CityList.fromJson(x)))
          : null,
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'data': data?.map((x) => x.toJson()).toList(),
      'message': message,
    };
  }
}

class CityList {
  final String? id;
  final String? cityName;
  final String? stateName;
  final String? stateId;
  final String? location;

  CityList({
    this.id,
    this.cityName,
    this.stateName,
    this.stateId,
    this.location,
  });

  factory CityList.fromJson(Map<String, dynamic> json) {
    return CityList(
      id: json['id'],
      cityName: json['city_name'],
      stateName: json['state_name'],
      stateId: json['state_id'],
      location: json['location'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'city_name': cityName,
      'state_name': stateName,
      'state_id': stateId,
      'location': location,
    };
  }
}
