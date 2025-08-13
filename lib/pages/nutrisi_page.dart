import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import '../widgets/data_table.dart';
import '../widgets/grafik.dart';
import '../widgets/Riwayat.dart';
import 'histori_page.dart';

class NutrisiPage extends StatefulWidget {
  @override
  _NutrisiPageState createState() => _NutrisiPageState();
}

class _NutrisiPageState extends State<NutrisiPage> {
  List<Map<String, String>> dataList = [];
  late Timer _timer;

  final databaseReference = FirebaseDatabase.instance.ref();

  @override
  void initState() {
    super.initState();
    _startAutoFetch();
  }

  void _startAutoFetch() {
    fetchDataFromFirebase(); // fetch sekali saat awal
    _timer = Timer.periodic(const Duration(seconds: 10), (timer) {
      fetchDataFromFirebase();
    });
  }

  void fetchDataFromFirebase() async {
    try {
      final snapshot = await databaseReference.child("TDS/Terbaru").get();
      if (snapshot.exists && snapshot.value is Map) {
        final data = Map<String, dynamic>.from(snapshot.value as Map);
        final tds = data['ppm'].toString();
        final waktu = data['waktu'].toString();

        final latestEntry = {
          'tanggal': waktu,
          'tds': tds,
        };

        // Cek apakah data sudah ada sebelumnya agar tidak duplikat
        if (!dataList.any((element) =>
            element['tanggal'] == latestEntry['tanggal'] &&
            element['tds'] == latestEntry['tds'])) {
          setState(() {
            dataList.add(latestEntry);
          });
        }
      }
    } catch (e) {
      debugPrint("Error fetching data: $e");
    }
  }

  void hapusData(int index) {
    setState(() {
      dataList.removeAt(index);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  Widget _buildTdsTerbaru() {
    if (dataList.isEmpty) {
      return const Text(
        "Belum ada data TDS/PPM tersedia",
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      );
    }

    final latest = dataList.last;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "TDS/PPM Terbaru",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Text(
            "Nilai: ${latest['tds']} ppm",
            style: const TextStyle(fontSize: 20, color: Colors.blue),
          ),
          Text(
            "Waktu: ${latest['tanggal']}",
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Monitoring Nutrisi"),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HistoriPage()),
              );
            },
          ),
        ],
      ),
      backgroundColor: Colors.grey[100],
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 400,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.blue[700],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Center(
                    child: Text(
                      'PENYIMPANAN DATA NUTRISI\nTANAMAN HIDROPONIK',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                _buildTdsTerbaru(),
                const SizedBox(height: 24),
                GrafikNutrisi(dataList: dataList),
                const SizedBox(height: 24),
                const Text(
                  "Riwayat",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 200, child: RiwayatNutrisi(dataList: dataList)),
                const SizedBox(height: 24),
                NutrisiDataTable(dataList: dataList, onDelete: hapusData),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
