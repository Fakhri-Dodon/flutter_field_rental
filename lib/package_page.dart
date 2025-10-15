  import 'package:field_rental/order_page.dart';
  import 'package:flutter/material.dart';
  import 'package:google_fonts/google_fonts.dart';

  class PackagePage extends StatefulWidget {
    final String title;
    final String subtitle;
    final int harga;
    final double rating;

    const PackagePage({
      super.key,
      required this.title,
      required this.subtitle,
      required this.harga,
      required this.rating,
    });

    @override
    State<PackagePage> createState() => _PackagePageState();
  }

  class _PackagePageState extends State<PackagePage> {
    @override
    Widget build(BuildContext context) {
      final int hargaAsli = widget.harga; 
      final int hours2 = 2;
      final int hours3 = 3;   
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text(
            "Package Duration",
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              buildPackageCard(1, "Hour", "Perfect for training", hargaAsli),
              buildPackageCard(2, "Hours", "Best value for groups", hargaAsli * hours2),
              buildPackageCard(3, "Hours", "Great for tournaments", hargaAsli * hours3),
            ],
          ),
        ),
      );
    }

    Widget buildPackageCard(int duration, String satuanWaktu, String desc, int price) {
      return GestureDetector(
        onTap: () {
          Navigator.push(context, 
            MaterialPageRoute(
              builder: (context) => OrderPage(
                title: widget.title,
                duration: duration,
                price: price,
              )
            )
          );
        },
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey, width: 1.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Durasi + deskripsi
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "$duration $satuanWaktu",
                    style: GoogleFonts.poppins(
                        fontSize: 16, fontWeight: FontWeight.w600)),
                  SizedBox(height: 4),
                  Text(desc,
                      style: GoogleFonts.poppins(
                          fontSize: 13, color: Colors.grey[600])),
                ],
              ),
              // Harga
              Text(
                "Rp ${price.toString().replaceAllMapped(
                  RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                  (m) => "${m[1]}.",
                )}",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      );
    }
  }