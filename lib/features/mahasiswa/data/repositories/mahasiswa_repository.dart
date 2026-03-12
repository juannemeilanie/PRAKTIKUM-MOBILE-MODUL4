import 'package:modul4/features/mahasiswa/data/models/mahasiswa_model.dart';

class MahasiswaRepository {
  Future<List<MahasiswaModel>> getMahasiswaList() async {
    await Future.delayed(const Duration(seconds: 1));

    return [
      MahasiswaModel(
        nama: 'Juanne Meilanie',
        nim: '434241026',
        email: 'Juanne@example.com',
        jurusan: 'Teknik Informatika',
        angkatan: '2024',
        status: 'aktif',
      ),
      MahasiswaModel(
        nama: 'Three Shella',
        nim: '2021001002',
        email: 'Shella@example.com',
        jurusan: 'Teknik Informatika',
        angkatan: '2022',
        status: 'aktif',
      ),
      MahasiswaModel(
        nama: 'Ludwina Nelyana',
        nim: '4382430675',
        email: 'Ludwina@example.com',
        jurusan: 'Teknik Informatika',
        angkatan: '2028',
        status: 'aktif',
      ),
    ];
  }

  Future<List<MahasiswaModel>> refreshMahasiswa() async {
    return getMahasiswaList();
  }
}