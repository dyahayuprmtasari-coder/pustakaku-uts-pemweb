
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pustaka_250104012/data/buku_service.dart';
import 'package:pustaka_250104012/core/konten_terpusat.dart';

class DetailBukuPage extends StatelessWidget {
  final String id;

  const DetailBukuPage({
    super.key,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    final int? idBuku = int.tryParse(id);

    final buku = idBuku == null
        ? null
        : BukuService.cariById(idBuku);

    if (buku == null) {
      return KontenTerpusat(
        child: const Padding(
          padding: EdgeInsets.all(24),
          child: Center(
            child: Text(
              'Buku tidak ditemukan',
              style: TextStyle(fontSize: 20),
            ),
          ),
        ),
      );
    }

    return KontenTerpusat(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Card(
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.menu_book,
                  size: 64,
                  color: Color(0xFF245C4F),
                ),
                const SizedBox(height: 20),

                Text(
                  buku.judul,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                Text('ID Buku: ${buku.id}'),
                const SizedBox(height: 10),

                Text('Penulis: ${buku.penulis}'),
                const SizedBox(height: 10),

                Text('Tahun Terbit: ${buku.tahun}'),
                const SizedBox(height: 10),

                Text('Kategori: ${buku.kategori}'),
                const SizedBox(height: 10),

                Text('Status: ${buku.status}'),

                const SizedBox(height: 24),

                ElevatedButton.icon(
                  onPressed: () => context.go('/buku'),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Kembali ke Daftar Buku'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF245C4F),
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
