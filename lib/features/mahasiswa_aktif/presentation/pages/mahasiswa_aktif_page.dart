import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:modul4/core/widgets/widgets.dart';
import 'package:modul4/features/mahasiswa_aktif/presentation/providers/mahasiswa_aktif_provider.dart';
import 'package:modul4/features/mahasiswa_aktif/presentation/widgets/mahasiswa_aktif_widget.dart';


class MahasiswaAktifPage extends ConsumerWidget {
  const MahasiswaAktifPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mahasiswaAktifState = ref.watch(mahasiswaAktifNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mahasiswa Aktif'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () {
              ref.invalidate(mahasiswaAktifNotifierProvider);
            },
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: mahasiswaAktifState.when(
        loading: () => const LoadingWidget(),

        error: (error, stack) => CustomErrorWidget(
          message: 'Gagal memuat data: ${error.toString()}',
          onRetry: () {
            ref.read(mahasiswaAktifNotifierProvider.notifier).refresh();
          },
        ),

        // State: Data
        data: (mahasiswaList) {
          return Column(
            children: [
              // Summary header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.08),
                ),
                child: Text(
                  'Total Aktif: ${mahasiswaList.length} Mahasiswa',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.blue,
                  ),
                ),
              ),
              Expanded(
                child: MahasiswaAktifListView(
                  mahasiswaList: mahasiswaList,
                  onRefresh: () {
                    ref.invalidate(mahasiswaAktifNotifierProvider);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}