

class CountryModel {
  final String name;
  final String officialName;
  final String cca3; 
  final String capital;
  final String region;
  final String subregion;
  final String flagUrl;
  final int population;
  final List<String> languages;
  final Map<String, String> currencies;
  final List<String> borders;

  CountryModel({
    required this.name,
    required this.officialName,
    required this.cca3, 
    required this.capital,
    required this.region,
    required this.subregion,
    required this.flagUrl,
    required this.population,
    required this.languages,
    required this.currencies,
    required this.borders,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    
    final List<String> parsedLanguages = [];
    if (json['languages'] != null) {
      (json['languages'] as Map<String, dynamic>).forEach((_, value) {
        parsedLanguages.add(value.toString());
      });
    }

    
    final Map<String, String> parsedCurrencies = {};
    if (json['currencies'] != null) {
      (json['currencies'] as Map<String, dynamic>).forEach((key, value) {
        if (value is Map && value['name'] != null) {
          parsedCurrencies[key] = value['name'].toString();
        }
      });
    }

    
    final List<String> parsedBorders = json['borders'] != null
        ? List<String>.from(json['borders'])
        : [];

    return CountryModel(
      name: json['name']?['common'] ?? 'Məlum deyil',
      officialName: json['name']?['official'] ?? 'Məlum deyil',
      cca3: json['cca3'] ?? '', 
      capital: (json['capital'] is List && (json['capital'] as List).isNotEmpty)
          ? json['capital'][0].toString()
          : 'Yoxdur',
      region: json['region'] ?? 'Məlum deyil',
      subregion: json['subregion'] ?? 'Məlum deyil',
      flagUrl: json['flags']?['png'] ?? '',
      population: json['population'] ?? 0,
      languages: parsedLanguages,
      currencies: parsedCurrencies,
      borders: parsedBorders,
    );
  }
}