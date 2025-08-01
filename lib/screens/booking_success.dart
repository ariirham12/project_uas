import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/booking_model.dart';
import 'home_screen.dart';

class BookingSuccess extends StatelessWidget {
  final Booking booking;

  const BookingSuccess({super.key, required this.booking});

  Future<void> deleteBooking(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> existing = prefs.getStringList('booking_history') ?? [];

    existing.remove(json.encode(booking.toJson()));
    await prefs.setStringList('booking_history', existing);

    Navigator.pop(context);
  }


  @override
  Widget build(BuildContext context) {
    final Color darkGreen = const Color(0xFF1B3B2F);
    final Color background = const Color(0xFFF8F5F0);

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: darkGreen,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Booking Berhasil', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(Icons.check_circle_outline, color: Colors.green, size: 80),
            const SizedBox(height: 16),
            const Text(
              'Booking Sukses!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            Align(
              alignment: Alignment.centerLeft,
              child: Text('Jenis Layanan: Haircut', style: TextStyle(color: darkGreen, fontSize: 16)),
            ),
            const SizedBox(height: 12),

            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    buildItem('Nama', booking.name, Icons.person),
                    buildItem('No Telepon', booking.phone, Icons.phone),
                    buildItem('Style', booking.style, Icons.cut),
                    buildItem('Tanggal', booking.date, Icons.calendar_today),
                    buildItem('Waktu', booking.time, Icons.access_time),
                    buildItem('Pembayaran', '${booking.payment}${booking.detail != null ? ' (${booking.detail})' : ''}', Icons.payment),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => deleteBooking(context),
                    icon: const Icon(Icons.delete),
                    label: const Text('Hapus'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red[700],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => HomeScreen()), // import HomeScreen dulu
                            (route) => false,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: darkGreen,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('Kembali ke Beranda'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildItem(String label, String value, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: Colors.black),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(value),
    );
  }
}
