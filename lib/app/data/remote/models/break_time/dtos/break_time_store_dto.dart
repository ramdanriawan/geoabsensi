
class BreakTimeStoreDto {
  String? breakType;
  int? breakTypeId;

  BreakTimeStoreDto(
      {
      this.breakType,
      });

  BreakTimeStoreDto.fromJson(Map<String, dynamic> json) {
    breakType = json['break_type'];
    breakTypeId = json['break_type_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['break_type'] = breakType;
    data['break_type_id'] = breakTypeId;

    return data;
  }
}