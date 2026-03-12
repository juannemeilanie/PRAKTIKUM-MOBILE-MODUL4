import 'package:modul4/features/profile/data/models/profile_model.dart';

class ProfileRepository {
  Future<ProfileModel> getProfile() async {
    await Future.delayed(const Duration(seconds: 1));

    // Data dummy profile
    return ProfileModel(
      nama: 'Admin D4TI',
      nip: '198501012010011001',
      email: 'admin.d4ti@example.ac.id',
      jabatan: 'Administrator',
      unitKerja: 'Program Studi D4 Teknik Informatika',
      telepon: '+62 888 1234 5678',
      alamat: 'Jl.Airlangga',
    );
  }

  Future<ProfileModel> updateProfile(ProfileModel profile) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return profile;
  }
}