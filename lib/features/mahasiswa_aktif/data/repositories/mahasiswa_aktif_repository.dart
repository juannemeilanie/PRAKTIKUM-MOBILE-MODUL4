import 'package:modul4/features/mahasiswa_aktif/data/models/mahasiswa_aktif_model.dart';

class MahasiswaAktifRepository {
  Future<List<MahasiswaAktifModel>> getMahasiswaAktifList() async {
    await Future.delayed(const Duration(seconds: 1));

    return [
      MahasiswaAktifModel(
        nama: 'Juanne Meilanie',
        nim: '434241026',
        email: 'Juanne@example.com',
        jurusan: 'Teknik Informatika',
        angkatan: '2024',
        semester: 4,
        kelas: 'TI-B1',
      ),
      MahasiswaAktifModel(
        nama: 'Three Shella ',
        nim: '2021001002',
        email: 'Shella@example.com',
        jurusan: 'Teknik Informatika',
        angkatan: '2022',
        semester: 8,
        kelas: 'TI-B2',
      ),
      MahasiswaAktifModel(
        nama: 'Ludwina Nelyana',
        nim: '4382430675',
        email: 'Ludwina@example.com',
        jurusan: 'Teknik Informatika',
        angkatan: '2028',
        semester: 2,
        kelas: 'TI-B1',
      ),
    ];
  }

  Future<List<MahasiswaAktifModel>> refreshMahasiswaAktif() async {
    return getMahasiswaAktifList();
  }
}