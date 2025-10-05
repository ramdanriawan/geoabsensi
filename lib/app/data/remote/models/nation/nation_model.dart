
import 'package:geoabsensi/domain/entities/nation_entity.dart';

class NationModel extends NationEntity {
  NationModel({
    required super.idNation,
    required super.nation,
    required super.idYear,
    required super.year,
    required super.population,
    required super.slugNation,
  });

  // Convert from JSON
  factory NationModel.fromJson(Map<String, dynamic> json) {
    return NationModel(
      idNation: json['ID Nation'],
      nation: json['Nation'],
      idYear: json['ID Year'],
      year: json['Year'],
      population: json['Population'],
      slugNation: json['Slug Nation'],
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'ID Nation': idNation,
      'Nation': nation,
      'ID Year': idYear,
      'Year': year,
      'Population': population,
      'Slug Nation': slugNation,
    };
  }
}
