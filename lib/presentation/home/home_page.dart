import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 48,
                padding: const EdgeInsets.only(left: 16),
                decoration: BoxDecoration(
                  color: Color(0xFFFDFCFC),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: TextField(
                  style: Theme.of(context).textTheme.bodyMedium,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    hintText: 'Search Location',
                    hintStyle: TextStyle(
                      color: Color(0xFFC4C4C4),
                      fontWeight: FontWeight.bold,
                    ),
                    border: InputBorder.none,
                    suffixIcon: Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: IconButton(
                        icon: Icon(Icons.search, color: Color(0xFFC4C4C4)),
                        onPressed: () {
                          // TODO: implement search action
                        },
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 80),
              Center(child: Image.asset('assets/claudy.png')),
              const SizedBox(height: 18),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Hyderabad',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 30,
                      ),
                    ),
                    const SizedBox(width: 5),
                    SvgPicture.asset('assets/arrow.svg'),
                  ],
                ),
              ),
              // const SizedBox(height: 16),
              Center(
                child: SizedBox(
                  width: 105,
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      Text(
                        '31',
                        style: GoogleFonts.poppins(
                          fontSize: 70,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF2C2C2C),
                        ),
                      ),
                      Positioned(
                        top: 5,
                        right: -1,
                        child: Text(
                          '°',
                          style: GoogleFonts.poppins(
                            fontSize: 28,
                            color: Color(0xFF2C2C2C),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 26),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                decoration: BoxDecoration(
                  color: Color(0xFFFDFCFC),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'TIME',
                          style: TextStyle(
                            color: Color(0xFFC4C4C4),
                            fontSize: 12,
                            height: 2.2,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '11:25 AM',
                          style: TextStyle(
                            color: Color(0xFF9A9A9A),
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'UV',
                          style: TextStyle(
                            color: Color(0xFFC4C4C4),
                            fontSize: 12,
                            height: 2.2,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '4',
                          style: TextStyle(
                            color: Color(0xFF9A9A9A),
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          '% RAIN',
                          style: TextStyle(
                            color: Color(0xFFC4C4C4),
                            fontSize: 12,
                            height: 2.2,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '58%',
                          style: TextStyle(
                            color: Color(0xFF9A9A9A),
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'AQ',
                          style: TextStyle(
                            color: Color(0xFFC4C4C4),
                            fontSize: 12,
                            height: 2.2,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '22',
                          style: TextStyle(
                            color: Color(0xFF9A9A9A),
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 11),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                decoration: BoxDecoration(
                  color: Color(0xFFFDFCFC),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SUNRISE & SUNSET',
                      style: TextStyle(
                        color: Color(0xFFC4C4C4),
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Center(
                      child: SvgPicture.asset('assets/sunrise_sunset.svg'),
                    ),
                    const SizedBox(height: 16),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Length of day: ',
                            style: TextStyle(
                              color: Color(0xFF9A9A9A),
                              fontSize: 10,
                            ),
                          ),
                          TextSpan(
                            text: '13H 12M',
                            style: TextStyle(color: Colors.black, fontSize: 10),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Remaining daylight: ',
                            style: TextStyle(
                              color: Color(0xFF9A9A9A),
                              fontSize: 10,
                            ),
                          ),
                          TextSpan(
                            text: '9H 22M',
                            style: TextStyle(color: Colors.black, fontSize: 10),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
