
import 'package:country_explorer/presentation/bloc/cubit/country_cubit.dart';
import 'package:country_explorer/presentation/bloc/cubit/country_state.dart';
import 'package:country_explorer/presentation/screens/details/country_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/custom_search_bar.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/country_tile.dart';
import '../../widgets/compare_bottom_sheet.dart'; 


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedContinentIndex = 0;
  final List<String> _continents = ['All', 'Europe', 'Asia', 'Africa', 'Americas', 'Oceania'];

  Widget _sortTile(BuildContext context, String label, SortType type) {
    return ListTile(
      title: Text(label, style: const TextStyle(color: AppColors.textPrimary)),
      onTap: () {
        context.read<CountryCubit>().sortCountries(type);
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          
          
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Country Explorer',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Dünyanı şüşə ekrandan kəşf et',
                    style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
                  ),
                ],
              ),
    
             GestureDetector(
                onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    
                    builder: (homeContext) => BlocProvider.value(
                      value: context.read<CountryCubit>(),
                      child: CountryDetailScreen(country: context.read<CountryCubit>().state is CountryLoaded
                          ? (context.read<CountryCubit>().state as CountryLoaded).countries.first
                          : throw Exception('Əvvəlcə ölkələr yüklənməlidir!')),
                    ),
                  ),
                );
              },
                child: const GlassCard(
                  padding: EdgeInsets.all(12),
                  borderRadius: 14,
                  child: Text('🎲', style: TextStyle(fontSize: 22)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          
          CustomSearchBar(
            onChanged: (value) {
              context.read<CountryCubit>().searchCountries(value);
            },
            onSortPressed: () {
            showModalBottomSheet(
              context: context,
              backgroundColor: Colors.transparent,
              builder: (_) => GlassCard(
                borderRadius: 20,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Sıralama', style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      )),
                      const SizedBox(height: 12),
                      _sortTile(context, '🔤 Ad: A → Z', SortType.nameAsc),
                      _sortTile(context, '🔤 Ad: Z → A', SortType.nameDesc),
                      _sortTile(context, '👥 Əhali: Az → Çox', SortType.populationAsc),
                      _sortTile(context, '👥 Əhali: Çox → Az', SortType.populationDesc),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ),
            );
          },
            onComparePressed: () {
              
              final countryCubit = context.read<CountryCubit>();

              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (modalContext) => BlocProvider.value(
                  
                  value: countryCubit,
                  child: const CompareBottomSheet(),
                ),
              );
            },
          ),
          const SizedBox(height: 20),

          
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _continents.length,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                final isSelected = _selectedContinentIndex == index;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedContinentIndex = index;
                      });
                      context.read<CountryCubit>().filterByContinent(_continents[index]);
                    },
                    child: GlassCard(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      borderRadius: 12,
                      child: Text(
                        _continents[index],
                        style: TextStyle(
                          color: isSelected ? AppColors.accentNeonBlue : AppColors.textPrimary,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),

          
          Expanded(
            child: BlocBuilder<CountryCubit, CountryState>(
              builder: (context, state) {
                if (state is CountryLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.accentNeonBlue),
                  );
                } else if (state is CountryLoaded) {
                  final countries = state.countries;
                  
                  if (countries.isEmpty) {
                    return const Center(
                      child: Text(
                        'Ölkə tapılmadı...',
                        style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: countries.length,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      final country = countries[index];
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
                } else if (state is CountryError) {
                  return Center(
                    child: Text(
                      'Xəta baş verdi: ${state.message}',
                      style: const TextStyle(color: Colors.redAccent),
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }
}