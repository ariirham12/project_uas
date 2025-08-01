import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'haircut.dart';
import 'karyawan.dart';
import 'booking.dart';
import 'login_screen.dart';
import 'booking_success.dart';
import '../models/booking_model.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Color darkGreen = const Color(0xFF1B3B2F);
  final Color background = const Color(0xFFF8F5F0);
  int _selectedIndex = 0;
  User? currentUser;

  @override
  void initState() {
    super.initState();
    currentUser = FirebaseAuth.instance.currentUser;
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _logout() async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _screens = [
      HomeContent(),
      BookingHistoryScreen(),
    ];

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: darkGreen,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: darkGreen),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.account_circle, size: 60, color: Colors.white),
                  const SizedBox(height: 8),
                  Text(
                    currentUser?.email ?? 'Email tidak tersedia',
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () {
                Navigator.pop(context);
                _onItemTapped(0);
              },
            ),
            ListTile(
              leading: const Icon(Icons.event_note),
              title: const Text('Aktivitas'),
              onTap: () {
                Navigator.pop(context);
                _onItemTapped(1);
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: _logout,
            ),
          ],
        ),
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: darkGreen,
        unselectedItemColor: Colors.grey[600],
        onTap: _onItemTapped,
        backgroundColor: Colors.white,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.event_note), label: 'Aktivitas'),
        ],
      ),
    );
  }
}

class BookingHistoryScreen extends StatefulWidget {
  @override
  State<BookingHistoryScreen> createState() => _BookingHistoryScreenState();
}

class _BookingHistoryScreenState extends State<BookingHistoryScreen> {
  List<Booking> _bookings = [];

  @override
  void initState() {
    super.initState();
    _loadBookingHistory();
  }

  Future<void> _loadBookingHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> history = prefs.getStringList('booking_history') ?? [];

    setState(() {
      _bookings = history
          .map((item) => Booking.fromJson(json.decode(item)))
          .toList()
          .reversed
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final Color background = const Color(0xFF1B3B2F);

    return Scaffold(
      backgroundColor: const Color(0xFFD6D6D6),
      appBar: AppBar(
        backgroundColor: background,
        title: const Text('Riwayat Booking', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: _bookings.isEmpty
          ? const Center(child: Text('Belum ada riwayat booking'))
          : ListView.builder(
        itemCount: _bookings.length,
        itemBuilder: (context, index) {
          final booking = _bookings[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(booking.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${booking.date} - ${booking.time}'),
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BookingSuccess(booking: booking),
                  ),
                );
                _loadBookingHistory();
              },
            ),
          );
        },
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  final Color darkGreen = const Color(0xFF1B3B2F);

  final List<Map<String, dynamic>> services = [
    {
      'icon': Icons.cut,
      'title': 'Haircut',
      'description': 'Layanan potong rambut modern dengan berbagai model pria.',
      'route': HaircutDetail(),
    },
    {
      'icon': Icons.person,
      'title': 'Karyawan',
      'description': 'Informasi lengkap tentang karyawan kami dan jadwal mereka.',
      'route': KaryawanDetail(),
    },
    {
      'icon': Icons.book_online,
      'title': 'Booking Form',
      'description': 'Isi formulir untuk memesan layanan dan pilih waktu yang kamu mau.',
      'route': BookingFormDetail(),
    },
  ];

  final String aboutDescription = '''
Nama: Barbershop Ayy
Jam Buka: 09.00 - 22.00
Sejak: 18-07-2025
Email: barbershop_ayy@gmail.com
Alamat: Jl. Raya Serang No.10, Tangerang
No. HP: +62 895 3417 71623
''';

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF8F5F0),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: ListView(
          children: [
            Text(
              'Welcome!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: darkGreen,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                'https://i.imgur.com/h0Iw1qs.png',
                fit: BoxFit.contain,
                width: double.infinity,
              ),
            ),
            const SizedBox(height: 12),
            Divider(thickness: 1, color: Colors.grey[400], height: 24),
            Text(
              'Layanan',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: darkGreen,
              ),
            ),
            const SizedBox(height: 12),
            ...services.map(
                  (service) => Card(
                color: darkGreen,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  leading: Icon(service['icon'], color: Colors.white),
                  title: Text(
                    service['title'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  subtitle: Text(
                    service['description'],
                    style: const TextStyle(color: Colors.white70),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white70),
                  onTap: () {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => service['route']),
                      );
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),
            Divider(thickness: 1, color: Colors.grey[400], height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.black, width: 1),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tentang Barbershop',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: darkGreen,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    aboutDescription,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[800],
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
