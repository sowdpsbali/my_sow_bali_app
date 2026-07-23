import 'package:flutter/material.dart';
import '../edit/edit_sow_screen.dart';
import '../../database/database_helper.dart';

class SOWDetailScreen extends StatelessWidget {
  final Map<String, dynamic> data;

  const SOWDetailScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail SOW"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Icon(Icons.assignment, size: 80, color: Colors.blue),

                const SizedBox(height: 20),

                detailItem("Nomor SOW", data["nomor"]),
                detailItem("Cabang", data["cabang"]),
                detailItem("Jenis Kendala", data["kendala"]),
                detailItem("Deskripsi", data["deskripsi"]),
                detailItem("Teknisi", data["teknisi"]),
                detailItem("Tanggal", data["tanggal"]),
                detailItem("Jam", data["jam"]),
                detailItem("Status", data["status"]),

                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.edit),
                    label: const Text("EDIT"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EditSOWScreen(data: data),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.delete),
                    label: const Text("HAPUS"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: const Text("Konfirmasi"),
                            content: const Text(
                              "Apakah Anda yakin ingin menghapus data ini?",
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: const Text("BATAL"),
                              ),
                              ElevatedButton(
                                onPressed: () async {
                                  await DatabaseHelper.instance.deleteSOW(
                                    data["id"],
                                  );

                                  if (!context.mounted) return;

                                  Navigator.pop(context); // Tutup dialog
                                  Navigator.pop(
                                    context,
                                    true,
                                  ); // Kembali ke History
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                  foregroundColor: Colors.white,
                                ),
                                child: const Text("HAPUS"),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ),

                const SizedBox(height: 10),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.arrow_back),
                    label: const Text("Kembali"),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget detailItem(String title, dynamic value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),

          const Text(" : "),

          Expanded(child: Text(value?.toString() ?? "-")),
        ],
      ),
    );
  }
}
