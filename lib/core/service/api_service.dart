import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@singleton
class ApiService {
  final _basUrl =
      "https://gist.githubusercontent.com/katafuchix/e7f68fd8bde63f54b1eed2c7cf08fa38/raw/3f602bc12d04f61e742953fc53a2170f477d6ca7/";
  final Dio dio;

  ApiService({required this.dio});

  Future<Map<String, dynamic>> get({required String endPoint}) async {
    var response = await dio.get('$_basUrl$endPoint');

    // response.dataがStringで返ってきた場合を考慮してパースする
    if (response.data is String) {
      return jsonDecode(response.data) as Map<String, dynamic>;
    }

    return response.data as Map<String, dynamic>;
  }
}
