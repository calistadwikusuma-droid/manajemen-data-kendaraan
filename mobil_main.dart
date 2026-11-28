
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Manajemen Kendaraan',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const HalamanKendaraan(),
    );
  }
}

class Kendaraan {
  String nama;
  String merek;
  String tipe;
  String tahun;
  String harga;

  Kendaraan({
    required this.nama,
    required this.merek,
    required this.tipe,
    required this.tahun,
    required this.harga,
  });
}

class HalamanKendaraan extends StatefulWidget {
  const HalamanKendaraan({super.key});

  @override
  State<HalamanKendaraan> createState() => _HalamanKendaraanState();
}

class _HalamanKendaraanState extends State<HalamanKendaraan> {

  List<Kendaraan> daftarKendaraan = [];

  // Fungsi tambah dan ubah data
  void formKendaraan({Kendaraan? kendaraan, int? index}) {

    final formKey = GlobalKey<FormState>();

    final namaController =
        TextEditingController(text: kendaraan?.nama ?? '');

    final merekController =
        TextEditingController(text: kendaraan?.merek ?? '');

    final tipeController =
        TextEditingController(text: kendaraan?.tipe ?? '');

    final tahunController =
        TextEditingController(text: kendaraan?.tahun ?? '');

    final hargaController =
        TextEditingController(text: kendaraan?.harga ?? '');

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            kendaraan == null ? 'Tambah Kendaraan' : 'Ubah Kendaraan',
          ),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  TextFormField(
                    controller: namaController,
                    decoration: const InputDecoration(
                      labelText: 'Nama Mobil/Motor',
                      prefixIcon: Icon(Icons.directions_car),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) =>
                        value!.isEmpty ? 'Nama harus diisi' : null,
                  ),

                  const SizedBox(height: 12),

                  TextFormField(
                    controller: merekController,
                    decoration: const InputDecoration(
                      labelText: 'Merek Kendaraan',
                      prefixIcon: Icon(Icons.business),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) =>
                        value!.isEmpty ? 'Merek harus diisi' : null,
                  ),

                  const SizedBox(height: 12),

                  TextFormField(
                    controller: tipeController,
                    decoration: const InputDecoration(
                      labelText: 'Tipe Kendaraan',
                      prefixIcon: Icon(Icons.category),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) =>
                        value!.isEmpty ? 'Tipe harus diisi' : null,
                  ),

                  const SizedBox(height: 12),

                  TextFormField(
                    controller: tahunController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Tahun Produksi',
                      prefixIcon: Icon(Icons.calendar_today),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null ||
                          !RegExp(r'^\d{4}$').hasMatch(value)) {
                        return 'Masukkan tahun 4 angka';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 12),

                  TextFormField(
                    controller: hargaController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Harga Kendaraan',
                      prefixIcon: Icon(Icons.money),
                      prefixText: 'Rp ',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null ||
                          double.tryParse(value) == null ||
                          double.parse(value) <= 0) {
                        return 'Masukkan harga yang benar';
                      }
                      return null;
                    },
                  ),

                ],
              ),
            ),
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Batal'),
            ),

            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {

                  setState(() {

                    if (kendaraan == null) {

                      daftarKendaraan.add(
                        Kendaraan(
                          nama: namaController.text,
                          merek: merekController.text,
                          tipe: tipeController.text,
                          tahun: tahunController.text,
                          harga: hargaController.text,
                        ),
                      );

                    } else {

                      daftarKendaraan[index!] = Kendaraan(
                        nama: namaController.text,
                        merek: merekController.text,
                        tipe: tipeController.text,
                        tahun: tahunController.text,
                        harga: hargaController.text,
                      );

                    }

                  });

                  Navigator.pop(context);

                  ScaffoldMessenger.of(this.context).showSnackBar(
                    SnackBar(
                      content: Text(
                        kendaraan == null
                            ? 'Data berhasil ditambahkan'
                            : 'Data berhasil diubah',
                      ),
                    ),
                  );
                }
              },
              child: const Text('Simpan'),
            ),

          ],
        );
      },
    );
  }

  // Fungsi hapus data
  void hapusKendaraan(int index) {

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Hapus Data'),
          content: const Text(
            'Apakah kamu yakin ingin menghapus kendaraan ini?',
          ),
          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Batal'),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {

                setState(() {
                  daftarKendaraan.removeAt(index);
                });

                Navigator.pop(context);

                ScaffoldMessenger.of(this.context).showSnackBar(
                  const SnackBar(
                    content: Text('Data berhasil dihapus'),
                  ),
                );

              },
              child: const Text('Hapus'),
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
        title: const Text(
          'Manajemen Data Kendaraan',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),

      body: Column(
        children: [

          // Bagian judul
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(15),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Column(
              children: [

                Icon(
                  Icons.directions_car,
                  size: 45,
                  color: Colors.white,
                ),

                SizedBox(height: 10),

                Text(
                  'Data Kendaraan',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  'Kelola data motor dan mobil dengan mudah',
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),

              ],
            ),
          ),

          // Judul daftar
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Daftar Kendaraan',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Daftar kendaraan
          Expanded(
            child: daftarKendaraan.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.directions_car_outlined,
                          size: 70,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Belum ada data kendaraan',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: daftarKendaraan.length,
                    itemBuilder: (context, index) {

                      final data = daftarKendaraan[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 7,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Row(
                                children: [

                                  const Icon(
                                    Icons.directions_car,
                                    size: 35,
                                    color: Colors.blue,
                                  ),

                                  const SizedBox(width: 10),

                                  Expanded(
                                    child: Text(
                                      data.nama,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                ],
                              ),

                              const Divider(),

                              Text('Merek : ${data.merek}'),
                              Text('Tipe : ${data.tipe}'),
                              Text('Tahun Produksi : ${data.tahun}'),
                              Text('Harga : Rp ${data.harga}'),

                              const SizedBox(height: 10),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [

                                  ElevatedButton.icon(
                                    onPressed: () {
                                      formKendaraan(
                                        kendaraan: data,
                                        index: index,
                                      );
                                    },
                                    icon: const Icon(Icons.edit),
                                    label: const Text('Ubah'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.orange,
                                      foregroundColor: Colors.white,
                                    ),
                                  ),

                                  const SizedBox(width: 8),

                                  ElevatedButton.icon(
                                    onPressed: () {
                                      hapusKendaraan(index);
                                    },
                                    icon: const Icon(Icons.delete),
                                    label: const Text('Hapus'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red,
                                      foregroundColor: Colors.white,
                                    ),
                                  ),

                                ],
                              ),

                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),

        ],
      ),

      // Tombol tambah
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          formKendaraan();
        },
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Kendaraan'),
      ),

    );
  }
}
