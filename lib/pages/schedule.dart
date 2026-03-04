import 'package:flutter/material.dart';

class ScheduleCheckPage extends StatefulWidget {
  const ScheduleCheckPage({super.key});

  @override
  State<ScheduleCheckPage> createState() => _ScheduleCheckPageState();
}

class _ScheduleCheckPageState extends State<ScheduleCheckPage> {
  final nameCtrl = TextEditingController();

  String route = 'Jogja → Surabaya';
  String day = 'Senin';
  bool reminder = true;

  @override
  void dispose() {
    nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final routes = ['Jogja → Surabaya', 'Jogja → Bandung', 'Jogja → Cirebon'];

    final days = [
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
      'Minggu',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Cek Jadwal')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Nama Penumpang (opsional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: route,
              items: routes
                  .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                  .toList(),
              onChanged: (v) => setState(() => route = v ?? route),
              decoration: const InputDecoration(
                labelText: 'Pilih Rute',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: day,
              items: days
                  .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                  .toList(),
              onChanged: (v) => setState(() => day = v ?? day),
              decoration: const InputDecoration(
                labelText: 'Pilih Hari',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  final name = nameCtrl.text.trim();
                  final who = name.isEmpty ? 'Penumpang' : name;

                  final jam = (day == 'Sabtu' || day == 'Minggu')
                      ? '08:00, 12:00, 18:00'
                      : '07:00, 11:00, 17:00';

                  final msg =
                      '$who • $route • $day\nJadwal: $jam\nReminder: ${reminder ? "ON" : "OFF"}';

                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(msg)));
                },
                icon: const Icon(Icons.search_rounded),
                label: const Text('Cari Jadwal'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
