
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../bloc/cubit/country_cubit.dart';
import '../bloc/cubit/country_state.dart';
import '../../../data/models/country_model.dart';
import 'glass_card.dart';

class CompareBottomSheet extends StatefulWidget {
  const CompareBottomSheet({super.key});

  @override
  State<CompareBottomSheet> createState() => _CompareBottomSheetState();
}

class _CompareBottomSheetState extends State<CompareBottomSheet> {
  CountryModel? country1;
  CountryModel? country2;

  @override
  Widget build(BuildContext context) {
    final state = context.read<CountryCubit>().state;
    if (state is! CountryLoaded) return const SizedBox();
    
    final allCountries = state.countries;

    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: const BoxDecoration(
        color: AppColors.bgGradientStart,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(width: 40, height: 5, decoration: const BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.all(Radius.circular(10)))),
          ),
          const SizedBox(height: 20),
          const Text('Ölkələri Müqayisə Et', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          const SizedBox(height: 20),

          
          Row(
            children: [
              Expanded(
                child: DropdownButton<CountryModel>(
                  hint: const Text('1-ci Ölkə', style: TextStyle(color: AppColors.textSecondary)),
                  value: country1,
                  isExpanded: true,
                  dropdownColor: AppColors.bgGradientStart,
                  items: allCountries.map((c) => DropdownMenuItem(value: c, child: Text(c.name, style: const TextStyle(color: Colors.white)))).toList(),
                  onChanged: (val) => setState(() => country1 = val),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: DropdownButton<CountryModel>(
                  hint: const Text('2-ci Ölkə', style: TextStyle(color: AppColors.textSecondary)),
                  value: country2,
                  isExpanded: true,
                  dropdownColor: AppColors.bgGradientStart,
                  items: allCountries.map((c) => DropdownMenuItem(value: c, child: Text(c.name, style: const TextStyle(color: Colors.white)))).toList(),
                  onChanged: (val) => setState(() => country2 = val),
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),

          
          if (country1 != null && country2 != null)
            Expanded(
              child: ListView(
                children: [
                  _buildCompareRow('Paytaxt', country1!.capital , country2!.capital ),
                  _buildCompareRow('Əhali', country1!.population.toString(), country2!.population.toString()),
                  _buildCompareRow('Region', country1!.region , country2!.region ),
                  _buildCompareRow('Subregion', country1!.subregion , country2!.subregion),
                ],
              ),
            )
          else
            const Expanded(
              child: Center(child: Text('Müqayisə üçün iki ölkə seçin', style: TextStyle(color: AppColors.textSecondary))),
            )
        ],
      ),
    );
  }

  Widget _buildCompareRow(String title, String val1, String val2) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: GlassCard(
        padding: const EdgeInsets.all(16),
        borderRadius: 12,
        child: Column(
          children: [
            Text(title, style: const TextStyle(color: AppColors.accentNeonBlue, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text(val1, style: const TextStyle(color: Colors.white), textAlign: TextAlign.start)),
                const Icon(Icons.compare_arrows, color: Colors.white30),
                Expanded(child: Text(val2, style: const TextStyle(color: Colors.white), textAlign: TextAlign.end)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}