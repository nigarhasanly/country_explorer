
import 'package:country_explorer/data/repositories/country_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/country_model.dart';
import 'country_state.dart';

enum SortType { none, nameAsc, nameDesc, populationAsc, populationDesc }

class CountryCubit extends Cubit<CountryState> {
  final CountryRepository repository;

  List<CountryModel> _allCountries = [];
  final List<CountryModel> _visitedCountries = [];
  String _currentSearchQuery = '';
  String _currentContinent = 'All';
  SortType _currentSort = SortType.none;

  CountryCubit({required this.repository}) : super(CountryInitial());

  List<CountryModel> get allCountries => _allCountries;
  List<CountryModel> get visitedCountries => _visitedCountries;

  
  Map<String, int> get visitedByContinent {
    final Map<String, int> result = {};
    for (final country in _visitedCountries) {
      final region = country.region.isEmpty ? 'Digər' : country.region;
      result[region] = (result[region] ?? 0) + 1;
    }
    return result;
  }

  void markAsVisited(CountryModel country) {
  final alreadyVisited = _visitedCountries.any((c) => c.cca3 == country.cca3);
  if (!alreadyVisited) {
    _visitedCountries.add(country);
    emit(CountryLoaded(countries: state is CountryLoaded 
        ? (state as CountryLoaded).countries 
        : _allCountries));
  }
}

  Future<void> fetchCountries() async {
    emit(CountryLoading());
    try {
      final countries = await repository.getAllCountries();
      _allCountries = countries;
      if (isClosed) return;
      emit(CountryLoaded(countries: countries));
    } catch (e) {
      if (isClosed) return;
      emit(CountryError(message: e.toString()));
    }
  }

  void searchCountries(String query) {
    _currentSearchQuery = query.toLowerCase();
    _applyFilters();
  }

  void filterByContinent(String continent) {
    _currentContinent = continent;
    _applyFilters();
  }

  void sortCountries(SortType sortType) {
    _currentSort = sortType;
    _applyFilters();
  }

  void _applyFilters() {
    List<CountryModel> filteredList = _allCountries;

    if (_currentContinent != 'All') {
      filteredList = filteredList.where((country) =>
        country.region.toLowerCase() == _currentContinent.toLowerCase()
      ).toList();
    }

    if (_currentSearchQuery.isNotEmpty) {
      filteredList = filteredList.where((country) =>
        country.name.toLowerCase().contains(_currentSearchQuery) ||
        country.capital.toLowerCase().contains(_currentSearchQuery)
      ).toList();
    }

    switch (_currentSort) {
      case SortType.nameAsc:
        filteredList.sort((a, b) => a.name.compareTo(b.name));
        break;
      case SortType.nameDesc:
        filteredList.sort((a, b) => b.name.compareTo(a.name));
        break;
      case SortType.populationAsc:
        filteredList.sort((a, b) => a.population.compareTo(b.population));
        break;
      case SortType.populationDesc:
        filteredList.sort((a, b) => b.population.compareTo(a.population));
        break;
      case SortType.none:
        break;
    }

    emit(CountryLoaded(countries: filteredList));
  }

  CountryModel? getRandomCountry() {
    if (_allCountries.isEmpty) return null;
    final random = DateTime.now().microsecondsSinceEpoch % _allCountries.length;
    return _allCountries[random];
  }

  List<CountryModel> getCountriesForComparison(String name1, String name2) {
    return _allCountries.where((c) => c.name == name1 || c.name == name2).toList();
  }

  CountryModel? getCountryByCode(String code) {
    if (_allCountries.isEmpty) return null;
    final cleanCode = code.trim().toLowerCase();
    try {
      return _allCountries.firstWhere(
        (country) => country.cca3.trim().toLowerCase() == cleanCode,
      );
    } catch (_) {
      try {
        return _allCountries.firstWhere(
          (country) =>
            country.name.trim().toLowerCase() == cleanCode ||
            country.officialName.trim().toLowerCase() == cleanCode,
        );
      } catch (_) {
        return null;
      }
    }
  }
}