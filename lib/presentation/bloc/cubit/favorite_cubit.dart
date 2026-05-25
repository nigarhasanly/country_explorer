
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import '../../../data/models/country_model.dart';
import 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  final GetStorage _box = GetStorage();
  final String _storageKey = 'favorite_countries';

  FavoriteCubit() : super(FavoriteInitial());

  
  void loadFavorites(List<CountryModel> allCountries) {
    final List<dynamic>? storedFavorites = _box.read<List<dynamic>>(_storageKey);
    
    if (storedFavorites == null) {
      emit(FavoriteLoaded(favoriteCountries: []));
      return;
    }

    
    final favorites = allCountries.where((country) {
      return storedFavorites.contains(country.name);
    }).toList();

    emit(FavoriteLoaded(favoriteCountries: favorites));
  }

  
  void toggleFavorite(CountryModel country, List<CountryModel> allCountries) {
    final List<dynamic> storedFavorites = _box.read<List<dynamic>>(_storageKey) ?? [];

    if (storedFavorites.contains(country.name)) {
      storedFavorites.remove(country.name);
    } else {
      storedFavorites.add(country.name);
    }

    _box.write(_storageKey, storedFavorites);
    
    
    loadFavorites(allCountries);
  }

  
  bool isFavorite(CountryModel country) {
    final List<dynamic> storedFavorites = _box.read<List<dynamic>>(_storageKey) ?? [];
    return storedFavorites.contains(country.name);
  }
}