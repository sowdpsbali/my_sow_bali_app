import 'package:flutter/material.dart';
import '../../database/database_helper.dart';

class EditSOWScreen extends StatefulWidget {
  final Map<String, dynamic> data;

  const EditSOWScreen({super.key, required this.data});

  @override
  State<EditSOWScreen> createState() => _EditSOWScreenState();
}

class _EditSOWScreenState extends State<EditSOWScreen> {
  late TextEditingController nomorController;
  late TextEditingController cabangController;
  late TextEditingController kendalaController;
  late TextEditingController deskripsiController;
  late TextEditingController teknisiController;
  late TextEditingController tanggalController;
  late TextEditingController jamController;
  late TextEditingController statusController;

  @override
  void initState() {
    super.initState();

    nomorController = TextEditingController(text: widget.data["nomor"] ?? "");

    cabangController = TextEditingController(text: widget.data["cabang"] ?? "");

    kendalaController = TextEditingController(
      text: widget.data["kendala"] ?? "",
    );

    deskripsiController = TextEditingController(
      text: widget.data["deskripsi"] ?? "",
    );

    teknisiController = TextEditingController(
      text: widget.data["teknisi"] ?? "",
    );

    tanggalController = TextEditingController(
      text: widget.data["tanggal"] ?? "",
    );

    jamController = TextEditingController(text: widget.data["jam"] ?? "");

    statusController = TextEditingController(
      text: widget.data["status"] ?? "Open",
    );
  }

  @override
  void dispose() {
    nomorController.dispose();
    cabangController.dispose();
    kendalaController.dispose();
    deskripsiController.dispose();
    teknisiController.dispose();
    tanggalController.dispose();
    jamController.dispose();
    statusController.dispose();
    super.dispose();
  }

  Widget buildTextField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit SOW"),
        centerTitle: true,
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            buildTextField(nomorController, "Nomor SOW"),

            buildTextField(cabangController, "Cabang"),

            buildTextField(kendalaController, "Jenis Kendala"),

            buildTextField(deskripsiController, "Deskripsi"),

            buildTextField(teknisiController, "Teknisi"),

            buildTextField(tanggalController, "Tanggal"),

            buildTextField(jamController, "Jam"),

            DropdownButtonFormField<String>(
              value: statusController.text.isEmpty
                  ? "OPEN"
                  : statusController.text,
              decoration: const InputDecoration(
                labelText: "Status",
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: "OPEN", child: Text("🟠 OPEN")),
                DropdownMenuItem(value: "PROGRESS", child: Text("🔵 PROGRESS")),
                DropdownMenuItem(value: "SELESAI", child: Text("🟢 SELESAI")),
              ],
              onChanged: (value) {
                statusController.text = value!;
              },
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () async {
                  await DatabaseHelper.instance.updateSOW(widget.data["id"], {
                    "nomor": nomorController.text,
                    "cabang": cabangController.text,
                    "kendala": kendalaController.text,
                    "deskripsi": deskripsiController.text,
                    "teknisi": teknisiController.text,
                    "tanggal": tanggalController.text,
                    "jam": jamController.text,
                    "status": statusController.text,
                  });

                  if (!mounted) return;

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Data berhasil diperbarui"),
                      backgroundColor: Colors.green,
                    ),
                  );
                  if (!mounted) return;
                  Navigator.pop(context, true);
                },
                child: const Text("UPDATE", style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
