
class VisitStoreDto {
  String? picture;
  double? lat;
  double? lng;
  int? visitTypeId;

 VisitStoreDto(
      {
      this.picture,
      this.lat,
      this.lng,
      this.visitTypeId,
      });

 VisitStoreDto.fromJson(Map<String, dynamic> json) {
    picture = json['picture'];
    lat = json['lat'];
    lng = json['lng'];
    visitTypeId = json['visit_type_id'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['picture'] = picture;
    data['lat'] = lat;
    data['lng'] = lng;
    data['visit_type_id'] = visitTypeId;

    return data;
  }
}
