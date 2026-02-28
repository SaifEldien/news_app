
import 'package:dio/dio.dart';

class DioHelper {
  static Dio dio  = Dio(
      BaseOptions (
        receiveDataWhenStatusError: true,
        baseUrl: 'https://newsapi.org',
    ),
  );

 static Future getData ( {required String url , required Map <String, dynamic> query} ) async {
   return await dio.get(url,queryParameters:  query);
  }


  }



