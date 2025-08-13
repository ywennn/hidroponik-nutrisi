import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class HistoriPage extends StatefulWidget {
  const HistoriPage({Key? key}) : super(key: key);

  @override
  _HistoriPageState createState() => _HistoriPageState();
}

class _HistoriPageState extends State<HistoriPage> {
  final databaseReference = FirebaseDatabase.instance.ref();
  List<Map<String, String>> historiList = [];

  @override
  void initState() {
    super.initState();
    fetchHistoryFromFirebase();
  }

  Future<void> fetchHistoryFromFirebase() async {
    try {
      final snapshot = await databaseReference.child("TDS/Riwayat").get();
      if (snapshot.exists && snapshot.value is Map) {
        final Map<dynamic, dynamic> historyMap =
            snapshot.value as Map<dynamic, dynamic>;
        List<Map<String, String>> fetchedData = [];

        historyMap.forEach((key, value) {
          final waktu = value['waktu']?.toString() ?? '';
          final ppm = value['ppm']?.toString() ?? '';
          fetchedData.add({'tanggal': waktu, 'tds': ppm});
        });

        fetchedData.sort((a, b) => b['tanggal']!.compareTo(a['tanggal']!)); // Terbaru dulu

        setState(() {
          historiList = fetchedData;
        });
      } else {
        debugPrint("Snapshot kosong atau tidak dalam bentuk Map.");
      }
    } catch (e) {
      debugPrint("Error fetch histori: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Histori TDS")),
      body: historiList.isEmpty
          ? const Center(child: Text("Tidak ada data histori tersedia."))
          : ListView.separated(
              itemCount: historiList.length,
              separatorBuilder: (context, _) => const Divider(),
              itemBuilder: (context, index) {
                final item = historiList[index];
                return ListTile(
                  leading: const Icon(Icons.history),
                  title: Text("Tanggal: ${item['tanggal']}"),
                  subtitle: Text("TDS: ${item['tds']} ppm"),
                );
              },
            ),
    );
  }
}
