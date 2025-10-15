import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:field_rental/package_page.dart';
import 'package:field_rental/history_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: Text(
          'Sports Courts',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.history, color: Colors.black),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HistoryPage()),
              );
            },
            tooltip: 'History',
          ),
          SizedBox(width: 8),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: ListView(
          children: [
            courtBooking(
              context,
              title: 'Futsal Court A',
              subtitle: 'Indoor - Air Conditioned',
              harga: 50000,
              rating: 4.8,
              imagePath: 'assets/images/futsal.png'
            ),
            courtBooking(
              context,
              title: 'Basketball Court B',
              subtitle: 'Outdoor - Premium Floor',
              harga: 75000,
              rating: 4.7,
              imagePath: 'assets/images/basket.png'
            ),
            courtBooking(
              context,
              title: 'Badminton Court C',
              subtitle: 'Indoor - Wooder Floor',
              harga: 45000,
              rating: 4.9,
              imagePath: 'assets/images/badmin.png'
            ),
            courtBooking(
              context,
              title: 'Tenis Court D',
              subtitle: 'Outdoor - Hard Surface',
              harga: 80000,
              rating: 4.6,
              imagePath: 'assets/images/tenis.png'
            ),
            courtBooking(
              context,
              title: 'Vollyball Court E',
              subtitle: 'Indoor - Synthetic Floor',
              harga: 60000,
              rating: 4.5,
              imagePath: 'assets/images/volly.png'
            ),
          ],
        ),
      ),
    );
  }

  Widget courtBooking(
    BuildContext context, {
      required String title, 
      required String subtitle, 
      required int harga, 
      required double rating,
      required String imagePath
    }) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            child: Image.asset(
              imagePath,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
      
          SizedBox(height: 15),
      
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 18),
                        SizedBox(width: 4),
                        Text(
                          rating.toString(),
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                // Subtitle
                Text(
                  subtitle,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 25),
            
                // Harga
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Rp. ${harga.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => "${m[1]}.")}/hour",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context, 
                          MaterialPageRoute(
                            builder: (context) => PackagePage(
                              title: title,
                              subtitle: subtitle,
                              harga: harga,
                              rating: rating,
                            )
                          )
                        );
                      },
                      child: Container(
                        height: 36,
                        width: 90,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            'Select',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 13),
              ],
            ),
          ),
        ],
      ),
    );
  }
}