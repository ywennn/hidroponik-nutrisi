import 'package:flutter/material.dart';

class RiwayatNutrisi extends StatelessWidget {
  final List<Map<String, String>> dataList;

  const RiwayatNutrisi({Key? key, required this.dataList}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      itemCount: dataList.length,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (context, index) {
        final item = dataList[index];
        return ListTile( // Hapus 'const' agar nilai bisa dievaluasi
          title: Text("Tanggal: ${item['tanggal']}"),
          subtitle: Text("TDS: ${item['tds']} ppm"),
        );
      },
    );
  }
}
