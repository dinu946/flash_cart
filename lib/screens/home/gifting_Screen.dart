import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GiftingScreen extends StatefulWidget {
  const GiftingScreen({super.key});

  @override
  State<GiftingScreen> createState() => _GiftingScreenState();
}

class _GiftingScreenState extends State<GiftingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        height: 290,

        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xffC32652), Color(0xffF8F5F5)],
          ),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.22),
              blurRadius: 3.3,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Stack(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // LOGO ....
                Positioned(
                  top: 44,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 40, left: 18),
                    child: SvgPicture.asset("assets/images/icon/logo.svg"),
                  ),
                ),

                // PROFILE PICTURE
                Padding(
                  padding: const EdgeInsets.only(top: 40, right: 18),
                  child: Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: Color(0xff00000085), width: 1),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(9.0),
                      child: SvgPicture.asset("assets/images/icon/Profile.svg",),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
