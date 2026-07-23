import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import '../../database/database_helper.dart';
import '../../models/sow_model.dart';

import '../history/history_screen.dart';

class SOWFormScreen extends StatefulWidget {
  const SOWFormScreen({super.key});

  @override
  State<SOWFormScreen> createState() => _SOWFormScreenState();
}

class _SOWFormScreenState extends State<SOWFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nomorController = TextEditingController();
  final TextEditingController teknisiController = TextEditingController();
  final TextEditingController tanggalController = TextEditingController();
  final TextEditingController jamController = TextEditingController();
  final TextEditingController deskripsiController = TextEditingController();

  String? cabang;
  String? kendala;

  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  final ImagePicker picker = ImagePicker();

  File? fotoSebelum;
  File? fotoSesudah;

  @override
  void dispose() {
    nomorController.dispose();
    teknisiController.dispose();
    tanggalController.dispose();
    jamController.dispose();
    deskripsiController.dispose();
    super.dispose();
  }

  Future<void> pilihTanggal() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2035),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
        tanggalController.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  Future<void> pilihJam() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        selectedTime = picked;
        jamController.text = picked.format(context);
      });
    }
  }

  Future<void> ambilFotoSebelum() async {
    final XFile? image = await picker.pickImage(source: ImageSource.camera);

    if (image != null) {
      setState(() {
        fotoSebelum = File(image.path);
      });
    }
  }

  Future<void> ambilFotoSesudah() async {
    final XFile? image = await picker.pickImage(source: ImageSource.camera);

    if (image != null) {
      setState(() {
        fotoSesudah = File(image.path);
      });
    }
  }

  Future<void> simpanData() async {
    if (_formKey.currentState!.validate()) {
      final data = SOWModel(
        nomor: nomorController.text,
        cabang: cabang ?? "",
        kendala: kendala ?? "",
        deskripsi: deskripsiController.text,
        teknisi: teknisiController.text,
        tanggal: tanggalController.text,
        jam: jamController.text,
        status: "OPEN",
      );
      await DatabaseHelper.instance.insertSOW({
        "nomor": data.nomor,
        "cabang": data.cabang,
        "kendala": data.kendala,
        "deskripsi": data.deskripsi,
        "teknisi": data.teknisi,
        "tanggal": data.tanggal,
        "jam": data.jam,
        "status": data.status,
        "foto_sebelum": fotoSebelum?.path,
        "foto_sesudah": fotoSesudah?.path,
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Data berhasil disimpan"),
          backgroundColor: Colors.green,
        ),
      );
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HistoryScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        elevation: 3,
        centerTitle: true,
        title: const Text(
          "FORM SERVICE ORDER",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: const [
                      Icon(Icons.assignment, color: Colors.blue, size: 70),

                      SizedBox(height: 15),

                      Text(
                        "SERVICE ORDER WORKFLOW",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 5),

                      Text(
                        "Silakan isi data pekerjaan teknisi",
                        style: TextStyle(color: Colors.grey, fontSize: 15),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),
              TextFormField(
                controller: nomorController,
                decoration: const InputDecoration(
                  labelText: "Nomor SOW",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Nomor SOW wajib diisi";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "📷 FOTO SEBELUM",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 15),

              Container(
                width: double.infinity,
                height: 220,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: fotoSebelum == null
                    ? const Center(
                        child: Text(
                          "Belum ada foto",
                          style: TextStyle(fontSize: 16),
                        ),
                      )
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(fotoSebelum!, fit: BoxFit.cover),
                      ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: ambilFotoSebelum,
                  icon: const Icon(Icons.camera_alt),
                  label: const Text("Ambil Foto Sebelum"),
                ),
              ),
              const SizedBox(height: 30),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "📷 FOTO SESUDAH",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 15),

              Container(
                width: double.infinity,
                height: 220,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: fotoSesudah == null
                    ? const Center(
                        child: Text(
                          "Belum ada foto",
                          style: TextStyle(fontSize: 16),
                        ),
                      )
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(fotoSesudah!, fit: BoxFit.cover),
                      ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: ambilFotoSesudah,
                  icon: const Icon(Icons.camera_alt),
                  label: const Text("Ambil Foto Sesudah"),
                ),
              ),

              const SizedBox(height: 30),
              const SizedBox(height: 20),
              TextFormField(
                controller: teknisiController,
                decoration: const InputDecoration(
                  labelText: "Nama Teknisi",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Nama Teknisi wajib diisi";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: tanggalController,
                readOnly: true,
                onTap: pilihTanggal,
                decoration: const InputDecoration(
                  labelText: "Tanggal",
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_month),
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: jamController,
                readOnly: true,
                onTap: pilihJam,
                decoration: const InputDecoration(
                  labelText: "Jam",
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.access_time),
                ),
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                initialValue: cabang,
                decoration: const InputDecoration(
                  labelText: "Cabang",
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: "KCU Denpasar",
                    child: Text("KCU Denpasar"),
                  ),
                  DropdownMenuItem(value: "KCU Kuta", child: Text("KCU Kuta")),
                  DropdownMenuItem(
                    value: "KCP Gatot Subroto Barat",
                    child: Text("KCP Gatot Subroto Barat"),
                  ),
                  DropdownMenuItem(
                    value: "KCP Gatot Subroto Timur",
                    child: Text("KCP Gatot Subroto Timur"),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    cabang = value;
                  });
                },
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                initialValue: kendala,
                decoration: const InputDecoration(
                  labelText: "Jenis Kendala",
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: "EDC Error",
                    child: Text("EDC Error"),
                  ),
                  DropdownMenuItem(
                    value: "ATM Error",
                    child: Text("ATM Error"),
                  ),
                  DropdownMenuItem(
                    value: "CRM Error",
                    child: Text("CRM Error"),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    kendala = value;
                  });
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: deskripsiController,
                maxLines: 5,
                decoration: const InputDecoration(
                  labelText: "Deskripsi Kendala",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: simpanData,
                  child: const Text("SIMPAN", style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
