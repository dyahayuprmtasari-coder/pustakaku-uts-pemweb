
import 'package:material_ui/material_ui.dart';
import 'package:pustaka_250104012/core/konten_terpusat.dart';
import 'package:pustaka_250104012/data/buku_service.dart';
import 'package:pustaka_250104012/models/buku.dart';
import 'package:pustaka_250104012/widgets/buku_card.dart';

class DaftarBukuPage extends StatefulWidget {
  const DaftarBukuPage({super.key});

  @override
  State<DaftarBukuPage> createState() => _DaftarBukuPageState();
}

class _DaftarBukuPageState extends State<DaftarBukuPage> {
  late Future<List<Buku>> futureBuku;

  @override
  void initState() {
    super.initState();
    futureBuku = BukuService.muatBuku();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8F5),
      body: KontenTerpusat(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: FutureBuilder<List<Buku>>(
            future: futureBuku,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              if (snapshot.hasError) {
                return const Center(
                  child: Text('Terjadi kesalahan saat memuat buku.'),
                );
              }

              final daftarBuku = snapshot.data ?? [];

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Daftar Buku',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('Total ${daftarBuku.length} buku'),
                  const SizedBox(height: 16),

                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        if (constraints.maxWidth < 600) {
                          return ListView.builder(
                            itemCount: daftarBuku.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(
                                  bottom: 12,
                                ),
                                child: BukuCard(
                                  buku: daftarBuku[index],
                                ),
                              );
                            },
                          );
                        }

                        return GridView.builder(
                          itemCount: daftarBuku.length,
                          gridDelegate:
                              const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 400,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                            mainAxisExtent: 175,
                          ),
                          itemBuilder: (context, index) {
                            return BukuCard(
                              buku: daftarBuku[index],
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
