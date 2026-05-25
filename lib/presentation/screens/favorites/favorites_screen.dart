
import 'package:country_explorer/presentation/bloc/cubit/country_cubit.dart';
import 'package:country_explorer/presentation/bloc/cubit/country_state.dart';
import 'package:country_explorer/presentation/bloc/cubit/favorite_cubit.dart';
import 'package:country_explorer/presentation/bloc/cubit/favorite_state.dart';
import 'package:country_explorer/presentation/screens/details/country_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/country_tile.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    final countryState = context.read<CountryCubit>().state;
    
    if (countryState is CountryLoaded) {
      context.read<FavoriteCubit>().loadFavorites(countryState.countries);
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          
          
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Sevimlilər',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Yaddaşa saxladığın xüsusi ölkələr',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 24),

          
          Expanded(
            child: BlocBuilder<FavoriteCubit, FavoriteState>(
              builder: (context, state) {
                if (state is FavoriteLoaded) {
                  final favCountries = state.favoriteCountries;

                  
                  if (favCountries.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('❤️', style: TextStyle(fontSize: 50)),
                          SizedBox(height: 16),
                          Text(
                            'Hələ ki heç bir ölkəni sevimli etməmisiniz.',
                            style: TextStyle(color: AppColors.textSecondary, fontSize: 15),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  }

                  
                  return ListView.builder(
                    itemCount: favCountries.length,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      final country = favCountries[index];
                      return CountryTile(
                        country: country,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => BlocProvider.value(
                                value: context.read<CountryCubit>(), 
                                child: CountryDetailScreen(country: country),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
                }
                
                
                
                return const Center(
                  child: CircularProgressIndicator(color: AppColors.accentNeonBlue),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}