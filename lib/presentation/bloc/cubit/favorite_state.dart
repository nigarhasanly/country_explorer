
import '../../../data/models/country_model.dart';

abstract class FavoriteState {}

class FavoriteInitial extends FavoriteState {}

class FavoriteLoaded extends FavoriteState {
  final List<CountryModel> favoriteCountries;
  FavoriteLoaded({required this.favoriteCountries});
}