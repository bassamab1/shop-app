

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReuseableTextWidget extends StatelessWidget {
  const ReuseableTextWidget({super.key, required this.title, required this.subtitle});

   final  String title;
  final  String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(  mainAxisAlignment: MainAxisAlignment.spaceBetween,children: [
        Text(title,style:GoogleFonts.roboto(fontSize: 16,
        fontWeight: FontWeight.bold,
        letterSpacing: 1)),

        Text(subtitle,style:GoogleFonts.roboto(fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
        color: Colors.blue)),


      ],),
    );
  }
}
