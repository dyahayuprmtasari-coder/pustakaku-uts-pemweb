
import 'package:pustaka_250104012/models/buku.dart';

class BukuService {
  static final List<Buku> _buku = [
    Buku.fromJson({
      'id': 1,
      'judul': 'Laskar Pelangi',
      'penulis': 'Andrea Hirata',
      'tahun': 2005,
      'kategori': 'Novel',
      'tersedia': true,
    }),
    Buku.fromJson({
      'id': 2,
      'judul': 'Bumi Manusia',
      'penulis': 'Pramoedya Ananta Toer',
      'tahun': 1980,
      'kategori': 'Novel',
      'tersedia': false,
    }),
    Buku.fromJson({
      'id': 3,
      'judul': 'Laut Bercerita',
      'penulis': 'Leila S. Chudori',
      'tahun': 2017,
      'kategori': 'Novel',
      'tersedia': true,
    }),
    Buku.fromJson({
      'id': 4,
      'judul': 'Filosofi Teras',
      'penulis': 'Henry Manampiring',
      'tahun': 2018,
      'kategori': 'Pengembangan Diri',
      'tersedia': true,
    }),
    Buku.fromJson({
      'id': 5,
      'judul': 'Atomic Habits',
      'penulis': 'James Clear',
      'tahun': 2018,
      'kategori': 'Pengembangan Diri',
      'tersedia': false,
    }),
    Buku.fromJson({
      'id': 6,
      'judul': 'Clean Code',
      'penulis': 'Robert C. Martin',
      'tahun': 2008,
      'kategori': 'Teknologi',
      'tersedia': true,
    }),
    Buku.fromJson({
      'id': 7,
      'judul': 'The Pragmatic Programmer',
      'penulis': 'Andrew Hunt & David Thomas',
      'tahun': 1999,
      'kategori': 'Teknologi',
      'tersedia': true,
    }),
    Buku.fromJson({
      'id': 8,
      'judul': 'Negeri 5 Menara',
      'penulis': 'Ahmad Fuadi',
      'tahun': 2009,
      'kategori': 'Novel',
      'tersedia': false,
    }),
  ];

  static Future<List<Buku>> muatBuku() async {
    await Future.delayed(const Duration(seconds: 1));
    return List.from(_buku);
  }

  static List<Buku> get semua => _buku;

  static int get jumlahTersedia =>
      _buku.where((buku) => buku.tersedia).length;

  static int get jumlahDipinjam =>
      _buku.where((buku) => !buku.tersedia).length;

  static Buku? cariById(int id) {
    for (var buku in _buku) {
      if (buku.id == id) {
        return buku;
      }
    }
    return null;
  }

  static void tambah(Buku buku) {
    _buku.add(buku);
  }

  static int get idBaru => _buku.length + 1;
}
