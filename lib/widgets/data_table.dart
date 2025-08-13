import 'package:flutter/material.dart';

class NutrisiDataTable extends StatelessWidget {
  final List<Map<String, String>> dataList;
  final Function(int) onDelete;

  const NutrisiDataTable({
    Key? key,
    required this.dataList,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DataTable(
        headingRowColor: MaterialStateColor.resolveWith(
          (states) => Colors.grey.shade200,
        ),
        columns: const [
          DataColumn(label: Text('TANGGAL')),
          DataColumn(label: Text('TDS')),
          DataColumn(label: Text('AKSI')),
        ],
        rows: dataList
            .asMap()
            .entries
            .map(
              (entry) => DataRow(cells: [
                DataCell(Text(entry.value['tanggal']!)),
                DataCell(Text(entry.value['tds']!)),
                DataCell(
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.grey),
                    onPressed: () => onDelete(entry.key),
                  ),
                ),
              ]),
            )
            .toList(),
      ),
    );
  }
}