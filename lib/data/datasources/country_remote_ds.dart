
import 'package:dio/dio.dart';
import '../models/country_model.dart';

abstract class CountryRemoteDataSource {
  Future<List<CountryModel>> getAllCountries();
}

class CountryRemoteDataSourceImpl implements CountryRemoteDataSource {
  final Dio dio;

  CountryRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<CountryModel>> getAllCountries() async {
    try {
      
const String url = 'https://restcountries.com/v3.1/all?fields=name,cca3,capital,region,subregion,flags,population,languages,currencies,borders';
      final response = await dio.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => CountryModel.fromJson(json)).toList();
      } else {
        throw Exception('Ölkələr yüklənərkən xəta baş verdi: Status ${response.statusCode}');
      }
    } on DioException catch (dioError) {
      
      throw Exception('Şəbəkə xətası (${dioError.type}): ${dioError.message}');
    } catch (e) {
      throw Exception('Gözlənilməz xəta: $e');
    }
  }
}