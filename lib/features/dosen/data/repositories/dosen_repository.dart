import 'dart:convert';
import 'package:modul4/features/dosen/data/models/dosen_model.dart';
// import 'package:http/http.dart' as http;
import 'package:dio/dio.dart';

class DosenRepository {
  // Future<List<DosenModel>> getDosenList() async {
  //   final response = await http.get(
  //     Uri.parse('https://jsonplaceholder.typicode.com/users'),
  //     headers: {'Accept': 'application/json'},
  //   );
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = jsonDecode(response.body);
  //     print(data);
  //     return data.map((json) => DosenModel.fromJson(json)).toList();
  //   } else{
  //     print('Error: ${response.statusCode} - ${response.body}');
  //     throw Exception('Gagal memuat data dosen: ${response.statusCode}');
  //   }
  // }

  final Dio _dio = Dio();

  Future<List<DosenModel>> getDosenList() async {
    try {
      final response = await _dio.get(
        'https://jsonplaceholder.typicode.com/users',
        options: Options(headers: {'Accept': 'application/json'}),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => DosenModel.fromJson(json)).toList();
      } else {
        throw Exception('Gagal memuat data dosen: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Error Dio: ${e.message}');
    }
  }
}