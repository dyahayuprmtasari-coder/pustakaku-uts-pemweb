
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

import 'package:pustaka_250104012/core/main_layout.dart';
import 'package:pustaka_250104012/pages/beranda_page.dart';
import 'package:pustaka_250104012/pages/daftar_buku_page.dart';
import 'package:pustaka_250104012/pages/detail_buku_page.dart';
import 'package:pustaka_250104012/pages/tambah_buku_page.dart';

void main() {
  usePathUrlStrategy();
  runApp(const PustakaKuApp());
}

final GoRouter _router = GoRouter(
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return MainLayout(child: child);
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const BerandaPage(),
        ),
        GoRoute(
          path: '/buku',
          builder: (context, state) => const DaftarBukuPage(),
        ),
        GoRoute(
          path: '/buku/:id',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return DetailBukuPage(id: id);
          },
        ),
        GoRoute(
          path: '/tambah',
          builder: (context, state) => const TambahBukuPage(),
        ),
      ],
    ),
  ],
  errorBuilder: (context, state) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 70,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            const Text(
              '404 - Halaman Tidak Ditemukan',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text('Maaf, halaman yang kamu cari tidak tersedia.'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => context.go('/'),
              child: const Text('Kembali ke Beranda'),
            ),
          ],
        ),
      ),
    );
  },
);

class PustakaKuApp extends StatelessWidget {
  const PustakaKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'PustakaKu',
      routerConfig: _router,
    );
  }
}
