
part of 'profile_cubit.dart';

abstract class ProfileState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ProfileInitial extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final String name;
  final String surname;
  final String language;
  final int visitedCount;

  ProfileLoaded({
    required this.name,
    required this.surname,
    required this.language,
    required this.visitedCount,
  });

  ProfileLoaded copyWith({
    String? name,
    String? surname,
    bool? isDarkTheme,
    String? language,
    int? visitedCount,
  }) {
    return ProfileLoaded(
      name: name ?? this.name,
      surname: surname ?? this.surname,
      language: language ?? this.language,
      visitedCount: visitedCount ?? this.visitedCount,
    );
  }

  @override
  List<Object?> get props => [name, surname, language, visitedCount];
}