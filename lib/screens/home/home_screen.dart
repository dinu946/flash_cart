import 'package:flash_cart/widget/search_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
TextEditingController controller=TextEditingController();
class _HomeScreenState extends State<HomeScreen> {
  TextEditingController controller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: 290,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xffA526C3), Color(0xffF8F5F5)],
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
            Column(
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
                          child: SvgPicture.asset("assets/images/icon/Profile.svg"),
                        ),
                      ),
                    ),
                  ],

                ),

                SizedBox(child: InputFild(hintText: "Search", controller: controller),)

              ],
            ),


          ],
        ),
      ),
    );
  }
}
