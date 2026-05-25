import 'package:country_explorer/data/repositories/country_repository.dart';
import 'package:country_explorer/presentation/bloc/cubit/country_cubit.dart';
import 'package:country_explorer/presentation/bloc/cubit/favorite_cubit.dart';
import 'package:country_explorer/presentation/screens/profile/cubit/profile_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import '../../data/datasources/country_remote_ds.dart';
import '../../data/repositories/country_repository_impl.dart';

final sl = GetIt.instance;

Future<void> init() async {
  
  sl.registerLazySingleton(() => Dio());

  
  sl.registerLazySingleton<CountryRemoteDataSource>(
    () => CountryRemoteDataSourceImpl(dio: sl()),
  );

  
  sl.registerLazySingleton<CountryRepository>(
    () => CountryRepositoryImpl(remoteDataSource: sl()),
  );

  
  sl.registerLazySingleton(() => CountryCubit(repository: sl()));
  
sl.registerLazySingleton(() => FavoriteCubit());


sl.registerLazySingleton(() => ProfileCubit());}