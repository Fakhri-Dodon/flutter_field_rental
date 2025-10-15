import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  String _getMonthName(int month) {
    switch (month) {
      case 1:
        return 'Jan';
      case 2:
        return 'Feb';
      case 3:
        return 'Mar';
      case 4:
        return 'Apr';
      case 5:
        return 'May';
      case 6:
        return 'Jun';
      case 7:
        return 'Jul';
      case 8:
        return 'Aug';
      case 9:
        return 'Sep';
      case 10:
        return 'Oct';
      case 11:
        return 'Nov';
      case 12:
        return 'Dec';
      default:
        return '';
    }
  }

  String _formatDate(DateTime d) {
    return '${_getMonthName(d.month)} ${d.day}, ${d.year}';
  }

  String _formatPrice(int price) {
    return 'Rp. ' +
        price
            .toString()
            .replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                (m) => '${m[1]}.');
  }

  @override
  Widget build(BuildContext context) {
    // Dummy data
    final List<Map<String, dynamic>> history = [
      {
        'date': DateTime.now().subtract(const Duration(days: 1)),
        'court': 'Futsal Court A',
        'price': 50000,
      },
      {
        'date': DateTime.now().subtract(const Duration(days: 7)),
        'court': 'Basketball Court B',
        'price': 75000,
      },
      {
        'date': DateTime.now().subtract(const Duration(days: 14)),
        'court': 'Badminton Court C',
        'price': 45000,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'History',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: history.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = history[index];
          final DateTime date = item['date'];
          final String court = item['court'];
          final int price = item['price'];

          return Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 2,
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.history, color: Colors.black54),
              ),
              title: Text(
                court,
                style:
                    GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                _formatDate(date),
                style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[600]),
              ),
              trailing: Text(
                _formatPrice(price),
                style:
                    GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700),
              ),
            ),
          );
        },
      ),
    );
  }
}
