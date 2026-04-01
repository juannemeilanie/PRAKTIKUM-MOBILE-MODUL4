import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:modul4/features/mahasiswa/data/models/mahasiswa_model.dart';
import 'package:modul4/features/mahasiswa/data/repositories/mahasiswa_repository.dart';
import 'package:modul4/core/services/local_storage_service.dart';

final mahasiswaRepositoryProvider = Provider<MahasiswaRepository>((ref) {
  return MahasiswaRepository();
});

final localStorageServiceProvider = Provider<LocalStorageService>((ref){
  return LocalStorageService();
});

final savedMahasiswaProvider = FutureProvider<List<Map<String, String>>>((ref) async {
  final storage = ref.watch(localStorageServiceProvider);
  return storage.getSavedMahasiswa();
});

class MahasiswaNotifier extends StateNotifier<AsyncValue<List<MahasiswaModel>>> {
  final MahasiswaRepository _repository;
  final LocalStorageService _storage;

  MahasiswaNotifier(this._repository, this._storage)
      : super(const AsyncValue.loading()) {
    loadMahasiswaList();
  }

  Future<void> loadMahasiswaList() async {
    state = const AsyncValue.loading();
    try {
      final data = await _repository.getMahasiswaList();
      state = AsyncValue.data(data);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> refresh() async {
    await loadMahasiswaList();
  }

  Future<void> saveSelectedMahasiswa(MahasiswaModel mahasiswa) async {
    await _storage.addMahasiswaToSavedList(
      mahasiswaId: mahasiswa.id.toString(),
      name: mahasiswa.name,
      email: mahasiswa.email,
    );
  }

  Future<void> removeSavedMahasiswa(String mahasiswaId) async{
    await _storage.removeSavedMahasiswa(mahasiswaId);
  }

  Future<void> clearSavedMahasiswa() async{
    await _storage.clearSavedMahasiswa();
  }
}

final mahasiswaNotifierProvider = StateNotifierProvider.autoDispose<
    MahasiswaNotifier,
    AsyncValue<List<MahasiswaModel>>
>((ref) {
  final repository = ref.watch(mahasiswaRepositoryProvider);
  final storage = ref.watch(localStorageServiceProvider);
  return MahasiswaNotifier(repository, storage);
});