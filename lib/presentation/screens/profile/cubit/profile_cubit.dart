
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:equatable/equatable.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final GetStorage _storage = GetStorage();

  static const _nameKey = 'profile_name';
  static const _surnameKey = 'profile_surname';
  static const _langKey = 'profile_lang';
  static const _visitedKey = 'profile_visited';

  ProfileCubit() : super(ProfileInitial()) {
    loadProfile();
  }

  void loadProfile() {
    final name = _storage.read<String>(_nameKey) ?? '';
    final surname = _storage.read<String>(_surnameKey) ?? '';
    final lang = _storage.read<String>(_langKey) ?? 'Azərbaycan';
    final visited = _storage.read<int>(_visitedKey) ?? 0;

    emit(ProfileLoaded(
      name: name,
      surname: surname,
      language: lang,
      visitedCount: visited,
    ));
  }

  void updateName(String name, String surname) {
    _storage.write(_nameKey, name);
    _storage.write(_surnameKey, surname);
    final current = state as ProfileLoaded;
    emit(current.copyWith(name: name, surname: surname));
  }

 
  void changeLanguage(String lang) {
    _storage.write(_langKey, lang);
    final current = state as ProfileLoaded;
    emit(current.copyWith(language: lang));
  }

  void incrementVisited() {
    final current = state as ProfileLoaded;
    final newCount = current.visitedCount + 1;
    _storage.write(_visitedKey, newCount);
    emit(current.copyWith(visitedCount: newCount));
  }
}