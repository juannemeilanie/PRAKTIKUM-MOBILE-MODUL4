class ProfileModel {
  final String nama;
  final String nip;
  final String email;
  final String jabatan;
  final String unitKerja;
  final String telepon;
  final String alamat;

  ProfileModel({
    required this.nama,
    required this.nip,
    required this.email,
    required this.jabatan,
    required this.unitKerja,
    required this.telepon,
    required this.alamat,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      nama: json['nama'] ?? '',
      nip: json['nip'] ?? '',
      email: json['email'] ?? '',
      jabatan: json['jabatan'] ?? '',
      unitKerja: json['unitKerja'] ?? '',
      telepon: json['telepon'] ?? '',
      alamat: json['alamat'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nama': nama,
      'nip': nip,
      'email': email,
      'jabatan': jabatan,
      'unitKerja': unitKerja,
      'telepon': telepon,
      'alamat': alamat,
    };
  }

  ProfileModel copyWith({
    String? nama,
    String? nip,
    String? email,
    String? jabatan,
    String? unitKerja,
    String? telepon,
    String? alamat,
  }) {
    return ProfileModel(
      nama: nama ?? this.nama,
      nip: nip ?? this.nip,
      email: email ?? this.email,
      jabatan: jabatan ?? this.jabatan,
      unitKerja: unitKerja ?? this.unitKerja,
      telepon: telepon ?? this.telepon,
      alamat: alamat ?? this.alamat,
    );
  }
}