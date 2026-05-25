
import 'package:country_explorer/presentation/bloc/cubit/country_cubit.dart';
import 'package:country_explorer/presentation/bloc/cubit/country_state.dart';
import 'package:country_explorer/presentation/screens/profile/cubit/profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/glass_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        if (state is! ProfileLoaded) {
          return const Center(child: CircularProgressIndicator());
        }

        final initials = (state.name.isNotEmpty ? state.name[0] : '?') +
            (state.surname.isNotEmpty ? state.surname[0] : '');

        return Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.bgGradientStart, AppColors.bgGradientEnd],
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const SizedBox(height: 16),

                  
                  GestureDetector(
                    onTap: () => _showEditDialog(context, state),
                    child: Column(
                      children: [
                        Container(
                          width: 90,
                          height: 90,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [AppColors.accentNeonBlue, AppColors.accentNeonPurple],
                            ),
                            boxShadow: [
                              BoxShadow(
                                
                               color: AppColors.accentNeonBlue.withValues(alpha: 0.4),
                                blurRadius: 20,
                                spreadRadius: 2,
                              )
                            ],
                          ),
                          child: Center(
                            child: Text(
                              initials.toUpperCase(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          state.name.isEmpty && state.surname.isEmpty
                              ? 'Ad əlavə et'
                              : '${state.name} ${state.surname}',
                          style: TextStyle(
                            color: state.name.isEmpty
                                ? AppColors.textSecondary
                                : AppColors.textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Düzəltmək üçün toxun',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                  
                  BlocBuilder<CountryCubit, CountryState>(
                    builder: (context, countryState) {
                      final cubit = context.read<CountryCubit>();
                      final visitedByContinent = cubit.visitedByContinent;

                      return GlassCard(
                        borderRadius: 20,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Qitəyə görə statistika',
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            if (visitedByContinent.isEmpty)
                              const Text(
                                'Hələ heç bir ölkəyə baxılmayıb',
                                style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
                              )
                            else
                              ...visitedByContinent.entries.map(
                                (entry) => Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 6),
                                  child: Row(
                                    children: [
                                      Text(
                                        _continentEmoji(entry.key),
                                        style: const TextStyle(fontSize: 20),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          entry.key,
                                          style: const TextStyle(color: AppColors.textPrimary),
                                        ),
                                      ),
                                      Text(
                                        '${entry.value} ölkə',
                                        style: const TextStyle(
                                          color: AppColors.accentNeonBlue,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),

                  
                  

                  const SizedBox(height: 16),

                  
                  GlassCard(
                    borderRadius: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Ayarlar',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),

                       

                        const Divider(color: Colors.white12),

                        
                        _buildLanguageRow(context),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }



 Widget _buildLanguageRow(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        const Icon(Icons.language_rounded, color: AppColors.accentNeonBlue, size: 20),
        const SizedBox(width: 12),
        const Expanded(
          child: Text('Dil',
              style: TextStyle(color: AppColors.textPrimary)),
        ),
        const Text(
          'Azərbaycan',
          style: TextStyle(color: AppColors.textSecondary),
        ),
      ],
    ),
  );
}

  void _showEditDialog(BuildContext context, ProfileLoaded state) {
    final nameCtrl = TextEditingController(text: state.name);
    final surnameCtrl = TextEditingController(text: state.surname);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.bgGradientEnd,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Profili Düzəlt',
            style: TextStyle(color: AppColors.textPrimary)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: _inputDecoration('Ad'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: surnameCtrl,
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: _inputDecoration('Soyad'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Ləğv et',
                style: TextStyle(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accentNeonBlue,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () {
              context
                  .read<ProfileCubit>()
                  .updateName(nameCtrl.text.trim(), surnameCtrl.text.trim());
              Navigator.pop(context);
            },
            child: const Text('Saxla',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: AppColors.textSecondary),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.white24),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.accentNeonBlue),
      ),
    );
  }
  
 String _continentEmoji(String continent) {
  switch (continent.toLowerCase()) {
    case 'europe': return '🇪🇺';
    case 'asia': return '🌏';
    case 'africa': return '🌍';
    case 'americas': return '🌎';
    case 'oceania': return '🌊';
    default: return '🌐';
  }
}
}