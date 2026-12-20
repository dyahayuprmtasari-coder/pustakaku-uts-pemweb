
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:pustaka_250104012/data/buku_service.dart';
import 'package:pustaka_250104012/widgets/kartu_statistik.dart';
import 'package:pustaka_250104012/widgets/buku_card.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final buku = BukuService.semua;
    final bukuTerbaru = buku.reversed.take(3).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8F5),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: const Color(0xFF245C4F),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Selamat Datang di PustakaKu',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Temukan dan kelola koleksi buku favoritmu.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                const Text(
                  'Statistik Perpustakaan',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                LayoutBuilder(
                  builder: (context, constraints) {
                    final lebar = constraints.maxWidth < 600
                        ? (constraints.maxWidth - 12) / 2
                        : (constraints.maxWidth - 24) / 3;

                    return Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        SizedBox(
                          width: lebar,
                          child: const KartuStatistik(
                            judul: 'Total Buku',
                            jumlah: 8,
                            warna: Color(0xFF245C4F),
                            ikon: Icons.menu_book,
                          ),
                        ),
                        SizedBox(
                          width: lebar,
                          child: const KartuStatistik(
                            judul: 'Tersedia',
                            jumlah: 5,
                            warna: Color(0xFF3D8B70),
                            ikon: Icons.check_circle,
                          ),
                        ),
                        SizedBox(
                          width: lebar,
                          child: const KartuStatistik(
                            judul: 'Dipinjam',
                            jumlah: 3,
                            warna: Color(0xFFC28A36),
                            ikon: Icons.bookmark,
                          ),
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 32),

                const Text(
                  'Buku Terbaru',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                ...bukuTerbaru.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: SizedBox(
                      height: 175,
                      child: BukuCard(buku: item),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () => context.go('/buku'),
                      icon: const Icon(Icons.library_books),
                      label: const Text('Lihat Semua Buku'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF245C4F),
                        foregroundColor: Colors.white,
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => context.go('/tambah'),
                      icon: const Icon(Icons.add),
                      label: const Text('Tambah Buku Baru'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
