import 'dart:convert';
import 'package:modul4/features/mahasiswa_aktif/data/models/mahasiswa_aktif_model.dart';
import 'package:http/http.dart' as http;
import 'package:dio/dio.dart';

class MahasiswaAktifRepository {
  // Future<List<MahasiswaAktifModel>> getMahasiswaAktifList() async {
  //   final response = await http.get(
  //     Uri.parse('https://jsonplaceholder.typicode.com/posts'),
  //     headers: {'Accept': 'application/json'},
  //   );
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = jsonDecode(response.body);
  //     return data.map((json) => MahasiswaAktifModel.fromJson(json)).toList();
  //   } else{
  //     throw Exception('Gagal memuat data mahasiswa aktif: ${response.statusCode}');
  //   }
  // }
  //
  // Future<List<MahasiswaAktifModel>> refreshMahasiswaAktif() async {
  //   return getMahasiswaAktifList();
  // }

  final Dio _dio = Dio();
  Future<List<MahasiswaAktifModel>> getMahasiswaAktifList() async {
    try {
      final response = await _dio.get(
        'https://jsonplaceholder.typicode.com/posts',
        options: Options(headers: {'Accept': 'application/json'}),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => MahasiswaAktifModel.fromJson(json)).toList();
      } else {
        throw Exception('Gagal memuat data mahasiswa aktif');
      }
    } on DioException catch (e) {
      throw Exception('Error Dio: ${e.message}');
    }
  }

  Future<List<MahasiswaAktifModel>> refreshMahasiswaAktif() async {
    return getMahasiswaAktifList();
  }
}