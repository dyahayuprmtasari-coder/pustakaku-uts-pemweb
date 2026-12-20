
class Validators {
  static String? wajib(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Bagian ini wajib diisi';
    }

    if (value.trim().length < 3) {
      return 'Minimal 3 karakter';
    }

    return null;
  }

  static String? tahun(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Tahun wajib diisi';
    }

    final angka = int.tryParse(value);

    if (angka == null) {
      return 'Tahun harus berupa angka';
    }

    if (angka < 1900 || angka > DateTime.now().year) {
      return 'Tahun harus antara 1900 dan ${DateTime.now().year}';
    }

    return null;
  }
}
