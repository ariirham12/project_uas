import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'booking_success.dart';
import '../models/booking_model.dart';
import 'package:lottie/lottie.dart';


class BookingFormDetail extends StatefulWidget {
  @override
  _BookingFormDetailState createState() => _BookingFormDetailState();
}

class _BookingFormDetailState extends State<BookingFormDetail> {
  final _formKey = GlobalKey<FormState>();
  final Color darkGreen = const Color(0xFF1B3B2F);
  final Color background = const Color(0xFFF8F5F0);

  String _serviceType = "Haircut";
  String? _name;
  String? _phone;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String? _selectedStyle;
  String? _paymentMethod;
  String? _selectedBank;
  String? _selectedEwallet;

  final List<Map<String, String>> styles = [
    {"name": "Classic Cut", "icon": "https://i.imgur.com/8pftlwy.png"},
    {"name": "Undercut", "icon": "https://i.imgur.com/uHZ3cNc.png"},
    {"name": "Fade", "icon": "https://i.imgur.com/B6vB6Iv.png"},
    {"name": "Buzz Cut", "icon": "https://i.imgur.com/1Ry1tKy.png"},
    {"name": "Pompadour", "icon": "https://i.imgur.com/7MOQozz.png"},
    {"name": "Mullet", "icon": "https://i.imgur.com/9zFkA4H.png"},
  ];

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _selectTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) setState(() => _selectedTime = picked);
  }

  Future<void> saveBooking(Booking booking) async {
    final prefs = await SharedPreferences.getInstance();
    final existing = prefs.getStringList('booking_history') ?? [];
    existing.add(json.encode(booking.toJson()));
    await prefs.setStringList('booking_history', existing);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: darkGreen,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Booking Form', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Text('Isi Formulir', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: darkGreen)),
              const SizedBox(height: 20),

              TextFormField(
                enabled: false,
                initialValue: _serviceType,
                decoration: InputDecoration(
                  labelText: 'Jenis Layanan',
                  disabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: darkGreen),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              TextFormField(
                decoration: const InputDecoration(labelText: 'Nama Lengkap', border: OutlineInputBorder()),
                validator: (value) => value == null || value.isEmpty ? 'Nama tidak boleh kosong' : null,
                onSaved: (value) => _name = value,
              ),
              const SizedBox(height: 20),

              TextFormField(
                decoration: const InputDecoration(labelText: 'Nomor Telepon', border: OutlineInputBorder()),
                validator: (value) => value == null || value.isEmpty ? 'Nomor telepon tidak boleh kosong' : null,
                onSaved: (value) => _phone = value,
              ),
              const SizedBox(height: 20),

              Text('Pilih Style:', style: TextStyle(fontWeight: FontWeight.bold, color: darkGreen)),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: styles.map((style) {
                  return ChoiceChip(
                    label: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.network(style['icon']!, width: 40, height: 40),
                        Text(style['name']!, style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                    selected: _selectedStyle == style['name'],
                    onSelected: (selected) {
                      setState(() {
                        _selectedStyle = selected ? style['name'] : null;
                      });
                    },
                    backgroundColor: Colors.grey[200],
                    selectedColor: darkGreen.withOpacity(0.6),
                  );
                }).toList(),
              ),

              const SizedBox(height: 20),
              InkWell(
                onTap: () => _selectDate(context),
                child: InputDecorator(
                  decoration: const InputDecoration(labelText: 'Pilih Tanggal', border: OutlineInputBorder()),
                  child: Text(_selectedDate == null
                      ? 'Belum dipilih'
                      : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'),
                ),
              ),
              const SizedBox(height: 20),

              InkWell(
                onTap: () => _selectTime(context),
                child: InputDecorator(
                  decoration: const InputDecoration(labelText: 'Pilih Jam', border: OutlineInputBorder()),
                  child: Text(_selectedTime == null ? 'Belum dipilih' : _selectedTime!.format(context)),
                ),
              ),

              const SizedBox(height: 20),
              Text('Metode Pembayaran:', style: TextStyle(fontWeight: FontWeight.bold, color: darkGreen)),
              DropdownButtonFormField<String>(
                value: _paymentMethod,
                decoration: const InputDecoration(border: OutlineInputBorder()),
                items: ['Bayar di Tempat', 'E-Wallet', 'Bank Transfer']
                    .map((method) => DropdownMenuItem(value: method, child: Text(method)))
                    .toList(),
                onChanged: (value) => setState(() => _paymentMethod = value),
                validator: (value) => value == null ? 'Pilih metode pembayaran' : null,
              ),

              if (_paymentMethod == 'Bank Transfer')
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: DropdownButtonFormField<String>(
                    value: _selectedBank,
                    decoration: const InputDecoration(labelText: 'Pilih Bank', border: OutlineInputBorder()),
                    items: ['BCA', 'Mandiri', 'BNI', 'BRI']
                        .map((bank) => DropdownMenuItem(value: bank, child: Text(bank)))
                        .toList(),
                    onChanged: (value) => setState(() => _selectedBank = value),
                  ),
                ),

              if (_paymentMethod == 'E-Wallet')
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: DropdownButtonFormField<String>(
                    value: _selectedEwallet,
                    decoration: const InputDecoration(labelText: 'Pilih E-Wallet', border: OutlineInputBorder()),
                    items: ['Gopay', 'OVO', 'ShopeePay', 'Dana']
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (value) => setState(() => _selectedEwallet = value),
                  ),
                ),

              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: darkGreen,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      if (_selectedDate == null || _selectedTime == null || _selectedStyle == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Mohon lengkapi semua data booking')),
                        );
                        return;
                      }

                      _formKey.currentState!.save();

                      final booking = Booking(
                        name: _name!,
                        phone: _phone!,
                        style: _selectedStyle!,
                        date: '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                        time: _selectedTime!.format(context),
                        payment: _paymentMethod!,
                        detail: _paymentMethod == 'Bank Transfer'
                            ? _selectedBank
                            : _paymentMethod == 'E-Wallet'
                            ? _selectedEwallet
                            : null,
                      );

                      await saveBooking(booking);

                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (_) => const Center(child: CircularProgressIndicator()),
                      );

                      await Future.delayed(const Duration(seconds: 1));
                      if (context.mounted) Navigator.of(context).pop();

                      await Future.delayed(const Duration(milliseconds: 200));
                      if (context.mounted) {
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (_) => Dialog(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            child: Container(
                              padding: const EdgeInsets.all(20),
                              width: MediaQuery.of(context).size.width * 0.8,
                              height: 400,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: 180,
                                    child: Lottie.asset('assets/payment.json'),
                                  ),
                                  const SizedBox(height: 20),
                                  const Text(
                                    'Booking Berhasil!',
                                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1B3B2F)),
                                  ),
                                  const SizedBox(height: 10),
                                  const Text(
                                    'Terima kasih sudah booking!',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(fontSize: 16),
                                  ),
                                  const SizedBox(height: 30),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF6D9773),
                                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                    ),
                                    onPressed: () {
                                      Navigator.pop(context);
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(builder: (_) => BookingSuccess(booking: booking)),
                                      );
                                    },
                                    child: const Text('Lihat Riwayat di Sini', style: TextStyle(color: Colors.white)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }
                    }
                  },
                  child: const Text('Booking Sekarang', style: TextStyle(fontSize: 16, color: Colors.white)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
