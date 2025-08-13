import 'package:firebase_database/firebase_database.dart';
import 'notification_service.dart';

class NutrisiMonitor {
  static void startListening() {
    final dbRef = FirebaseDatabase.instance.ref("TDS/Riwayat");

    dbRef.limitToLast(1).onChildAdded.listen((event) {
      if (event.snapshot.value is Map) {
        final data = Map<String, dynamic>.from(event.snapshot.value as Map);

        final ppm = double.tryParse(data['ppm']?.toString() ?? '');

        if (ppm != null) {
          if (ppm < 1050) {
            NotificationService.showNotification(
              title: 'Nutrisi Rendah',
              body: 'PPM sekarang $ppm — segera tambahkan nutrisi!',
            );
          } else if (ppm > 1400) {
            NotificationService.showNotification(
              title: 'Nutrisi Tinggi',
              body: 'PPM sekarang $ppm — kurangi nutrisi!',
            );
          }
        }
      }
    });
  }
}
