
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:pustaka_250104012/models/buku.dart';

class BukuCard extends StatelessWidget {
  final Buku buku;
  final VoidCallback? onTap;

  const BukuCard({
    super.key,
    required this.buku,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap ?? () {
          context.go('/buku/${buku.id}');
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                buku.judul,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Penulis: ${buku.penulis}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text('Tahun: ${buku.tahun}'),
              const SizedBox(height: 5),
              Text(
                buku.status,
                style: TextStyle(
                  color: buku.tersedia ? Colors.green : Colors.red,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 5),
              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'Lihat Detail →',
                  style: TextStyle(
                    color: Color(0xFF245C4F),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
