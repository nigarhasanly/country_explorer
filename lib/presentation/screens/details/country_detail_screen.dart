
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; 
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/country_model.dart';
import '../../bloc/cubit/country_cubit.dart'; 
import '../../widgets/glass_card.dart';

class CountryDetailScreen extends StatefulWidget {
  final CountryModel country;
  const CountryDetailScreen({super.key, required this.country});

  @override
  State<CountryDetailScreen> createState() => _CountryDetailScreenState();
}

class _CountryDetailScreenState extends State<CountryDetailScreen> {
  @override
  void initState() {
    super.initState();
    
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<CountryCubit>().markAsVisited(widget.country);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final country = widget.country; 
    
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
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
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        country.name,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                
                GlassCard(
                  padding: const EdgeInsets.all(12),
                  borderRadius: 24,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: CachedNetworkImage(
                      imageUrl: country.flagUrl,
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) => const SizedBox(
                        height: 200,
                        child: Center(child: Icon(Icons.flag, color: Colors.white30, size: 50)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                
                GlassCard(
                  borderRadius: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailRow('Rəsmi Adı:', country.officialName),
                      _buildDetailRow('Paytaxt:', country.capital),
                      _buildDetailRow('Region:', '${country.region} (${country.subregion})'),
                      _buildDetailRow(
                        'Əhali:', 
                        country.population.toString().replaceAllMapped(
                          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), 
                          (Match m) => '${m[1]},'
                        ),
                      ),
                      _buildDetailRow('Dillər:', country.languages.isEmpty ? 'Yoxdur' : country.languages.join(', ')),
                      _buildDetailRow(
                        'Valyuta:', 
                        country.currencies.isEmpty 
                            ? 'Yoxdur' 
                            : country.currencies.entries.map((e) => '${e.key} (${e.value})').join(', '),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                
                const Text(
                  'Sərhəd Qonşuları',
                  style: TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                
                country.borders.isEmpty
                    ? const GlassCard(
                        child: Center(
                          child: Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Text(
                              'Bu ölkənin quru sərhədi yoxdur (Ada ölkəsidir).', 
                              style: TextStyle(color: AppColors.textSecondary),
                            ),
                          ),
                        ),
                      )
                    : GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                          childAspectRatio: 2,
                        ),
                        itemCount: country.borders.length,
                        itemBuilder: (gridContext, index) { 
                          final borderCode = country.borders[index];
                          
                          return GestureDetector(
                            onTap: () {
                              
                              final countryCubit = context.read<CountryCubit>();
                               
                              final rootNavigator = Navigator.of(context);

                              
                              final neighborCountry = countryCubit.getCountryByCode(borderCode);

                              if (neighborCountry != null) {
                                
                                rootNavigator.push(
                                  MaterialPageRoute(
                                    builder: (modalContext) => BlocProvider.value(
                                      value: countryCubit, 
                                      child: CountryDetailScreen(country: neighborCountry),
                                    ),
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('$borderCode tapılmadı.')),
                                );
                              }
                            },
                            child: GlassCard(
                              padding: EdgeInsets.zero,
                              borderRadius: 10,
                              child: Center(
                                child: Text(
                                  borderCode,
                                  style: const TextStyle(
                                    color: AppColors.accentNeonBlue,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  
  Widget _buildDetailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              title,
              style: const TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}