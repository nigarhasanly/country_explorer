
import 'package:country_explorer/data/repositories/country_repository.dart';

import '../datasources/country_remote_ds.dart';
import '../models/country_model.dart';

class CountryRepositoryImpl implements CountryRepository {
  final CountryRemoteDataSource remoteDataSource;

  CountryRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<CountryModel>> getAllCountries() async {
    
    return await remoteDataSource.getAllCountries();
  }
}