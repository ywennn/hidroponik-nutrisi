import 'package:flutter/material.dart';

class InputForm extends StatelessWidget {
  final TextEditingController tdsController;
  final TextEditingController tanggalController;
  final VoidCallback onSave;

  const InputForm({
    Key? key,
    required this.tdsController,
    required this.tanggalController,
    required this.onSave,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text("TDS", style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        TextField(
          controller: tdsController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        const Text("Tanggal", style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        TextField(
          controller: tanggalController,
          decoration: const InputDecoration(
            hintText: 'DD/MM/YYYY',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: onSave,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          child: const Text(
            'SIMPAN',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}