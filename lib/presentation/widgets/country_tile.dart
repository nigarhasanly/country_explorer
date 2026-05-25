
import 'package:country_explorer/presentation/bloc/cubit/country_cubit.dart';
import 'package:country_explorer/presentation/bloc/cubit/country_state.dart';
import 'package:country_explorer/presentation/bloc/cubit/favorite_cubit.dart';
import 'package:country_explorer/presentation/bloc/cubit/favorite_state.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/app_colors.dart';
import '../../data/models/country_model.dart';
import 'glass_card.dart';

class CountryTile extends StatelessWidget {
  final CountryModel country;
  final VoidCallback onTap;

  const CountryTile({
    super.key,
    required this.country,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: GestureDetector(
        onTap: onTap,
        child: GlassCard(
          padding: const EdgeInsets.all(12),
          borderRadius: 18,
          child: Row(
            children: [
              
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: country.flagUrl,
                  width: 60,
                  height: 40,
                  fit: BoxFit.cover,
                  
                  placeholder: (context, url) => Container(
                    width: 60,
                    height: 40,
                    color: AppColors.glassBorderColor,
                    child: const Center(
                      child: SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.accentNeonBlue),
                      ),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    width: 60,
                    height: 40,
                    color: AppColors.glassBorderColor,
                    child: const Icon(Icons.flag_rounded, color: AppColors.textSecondary),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              
              
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      country.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Capital: ${country.capital}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                    ),
                  ],
                ),
              ),
              
              
              BlocBuilder<FavoriteCubit, FavoriteState>(
                builder: (context, favoriteState) {
                  final favoriteCubit = context.read<FavoriteCubit>();
                  
                  
                  if (context.read<CountryCubit>().state is CountryLoaded && favoriteState is FavoriteInitial) {
                    final allCountries = (context.read<CountryCubit>().state as CountryLoaded).countries;
                    favoriteCubit.loadFavorites(allCountries);
                  }

                  final isFav = favoriteCubit.isFavorite(country);

                  return IconButton(
                    icon: Icon(
                      isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                      color: isFav ? Colors.redAccent : AppColors.textSecondary,
                    ),
                    onPressed: () {
                      if (context.read<CountryCubit>().state is CountryLoaded) {
                        final allCountries = (context.read<CountryCubit>().state as CountryLoaded).countries;
                        favoriteCubit.toggleFavorite(country, allCountries);
                      }
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}