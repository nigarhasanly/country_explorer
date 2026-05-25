
import 'package:country_explorer/presentation/screens/profile/cubit/profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/app_colors.dart';
import '../../core/di/injection_container.dart';
import '../bloc/cubit/country_cubit.dart';
import '../bloc/cubit/favorite_cubit.dart';
import 'home/home_screen.dart';
import 'favorites/favorites_screen.dart';
import 'profile/profile_screen.dart';

class MainDashboard extends StatefulWidget {
  const MainDashboard({super.key});

  @override
  State<MainDashboard> createState() => _MainDashboardState();
}

class _MainDashboardState extends State<MainDashboard> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<CountryCubit>()..fetchCountries()),
        BlocProvider(create: (_) => sl<FavoriteCubit>()),
        
        BlocProvider.value(value: sl<ProfileCubit>()),
      ],
      child: Builder(
        builder: (context) {
          final List<Widget> pages = const [
            HomeScreen(),
            FavoritesScreen(),
            ProfileScreen(),
          ];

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
                child: IndexedStack(
                  index: _currentIndex,
                  children: pages,
                ),
              ),
            ),
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: _currentIndex,
              onTap: (index) => setState(() => _currentIndex = index),
              backgroundColor: Colors.transparent,
              selectedItemColor: AppColors.accentNeonBlue,
              unselectedItemColor: AppColors.textSecondary,
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.public_rounded), label: 'Kəşf et'),
                BottomNavigationBarItem(icon: Icon(Icons.favorite_rounded), label: 'Sevimlilər'),
                BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profil'),
              ],
            ),
          );
        },
      ),
    );
  }
}