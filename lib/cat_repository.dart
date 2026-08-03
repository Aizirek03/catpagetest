import 'package:dio/dio.dart';
import 'cat_model.dart';

class CatRepository {
  final Dio dio = Dio();

  Future<CatModel> getCat() async {
    final response = await dio.get(
      'https://api.thecatapi.com/v1/images/search',
    );

    print(response.data);

    return CatModel.fromJson(response.data[0]);
  }
}