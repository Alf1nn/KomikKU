import 'package:flutter/material.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final TextEditingController namaController = TextEditingController();
  final TextEditingController komikController = TextEditingController();
  final TextEditingController komentarController = TextEditingController();

  @override
  void dispose() {
    namaController.dispose();
    komikController.dispose();
    komentarController.dispose();
    super.dispose();
  }

  void kirimData() {
    String nama = namaController.text;
    String komik = komikController.text;
    String komentar = komentarController.text;

    if (nama.isEmpty || komik.isEmpty || komentar.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Semua kolom harus diisi!'),
          backgroundColor: Colors.red,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Terima kasih, $nama! Rekomendasi komik "$komik" berhasil dikirim.',
          ),
          backgroundColor: Colors.green,
        ),
      );

      namaController.clear();
      komikController.clear();
      komentarController.clear();
    }
  }

  void tampilkanDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Informasi'),
          content: const Text(
            'Form ini digunakan untuk memberi komentar atau merekomendasikan komik baru.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Tutup'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Rekomendasi Komik'),
      ),
      body: Container(
        color: Colors.orange[50],
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              'Rekomendasikan Komik',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Isi form di bawah untuk memberikan komentar atau rekomendasi komik.',
              style: TextStyle(fontSize: 15),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: 'Nama',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: komikController,
              decoration: const InputDecoration(
                labelText: 'Judul Komik Favorit',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.book),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: komentarController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Komentar',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.comment),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
              onPressed: kirimData,
              child: const Text('Kirim'),
            ),

            const SizedBox(height: 10),

            OutlinedButton(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
              onPressed: tampilkanDialog,
              child: const Text('Info Form'),
            ),
          ],
        ),
      ),
    );
  }
}