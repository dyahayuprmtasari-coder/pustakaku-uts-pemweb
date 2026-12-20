
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:pustaka_250104012/core/konten_terpusat.dart';
import 'package:pustaka_250104012/core/validators.dart';
import 'package:pustaka_250104012/data/buku_service.dart';
import 'package:pustaka_250104012/models/buku.dart';

class TambahBukuPage extends StatefulWidget {
  const TambahBukuPage({super.key});

  @override
  State<TambahBukuPage> createState() => _TambahBukuPageState();
}

class _TambahBukuPageState extends State<TambahBukuPage> {
  final _formKey = GlobalKey<FormState>();
  final _judulController = TextEditingController();
  final _penulisController = TextEditingController();
  final _tahunController = TextEditingController();

  String _kategori = 'Novel';
  bool _tersedia = true;

  void _simpanBuku() {
    if (_formKey.currentState!.validate()) {
      final buku = Buku(
        id: BukuService.idBaru,
        judul: _judulController.text.trim(),
        penulis: _penulisController.text.trim(),
        tahun: int.parse(_tahunController.text),
        kategori: _kategori,
        tersedia: _tersedia,
      );

      BukuService.tambah(buku);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Buku berhasil ditambahkan!'),
          backgroundColor: Colors.green,
        ),
      );

      context.go('/buku');
    }
  }

  void _resetForm() {
    _formKey.currentState!.reset();
    _judulController.clear();
    _penulisController.clear();
    _tahunController.clear();

    setState(() {
      _kategori = 'Novel';
      _tersedia = true;
    });
  }

  @override
  void dispose() {
    _judulController.dispose();
    _penulisController.dispose();
    _tahunController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8F5),
      body: KontenTerpusat(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Tambah Buku Baru',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 24),

                        TextFormField(
                          controller: _judulController,
                          decoration: const InputDecoration(
                            labelText: 'Judul Buku',
                            border: OutlineInputBorder(),
                          ),
                          validator: Validators.wajib,
                        ),

                        const SizedBox(height: 16),

                        TextFormField(
                          controller: _penulisController,
                          decoration: const InputDecoration(
                            labelText: 'Nama Penulis',
                            border: OutlineInputBorder(),
                          ),
                          validator: Validators.wajib,
                        ),

                        const SizedBox(height: 16),

                        TextFormField(
                          controller: _tahunController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Tahun Terbit',
                            border: OutlineInputBorder(),
                          ),
                          validator: Validators.tahun,
                        ),

                        const SizedBox(height: 16),

                        DropdownButtonFormField<String>(
                          initialValue: _kategori,
                          decoration: const InputDecoration(
                            labelText: 'Kategori Buku',
                            border: OutlineInputBorder(),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: 'Novel',
                              child: Text('Novel'),
                            ),
                            DropdownMenuItem(
                              value: 'Pengembangan Diri',
                              child: Text('Pengembangan Diri'),
                            ),
                            DropdownMenuItem(
                              value: 'Teknologi',
                              child: Text('Teknologi'),
                            ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                _kategori = value;
                              });
                            }
                          },
                        ),

                        const SizedBox(height: 12),

                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Buku tersedia'),
                          value: _tersedia,
                          activeThumbColor: const Color(0xFF245C4F),
                          onChanged: (value) {
                            setState(() {
                              _tersedia = value;
                            });
                          },
                        ),

                        const SizedBox(height: 20),

                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: _simpanBuku,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      const Color(0xFF245C4F),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                ),
                                child: const Text('Simpan Buku'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            OutlinedButton(
                              onPressed: _resetForm,
                              child: const Text('Reset'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
