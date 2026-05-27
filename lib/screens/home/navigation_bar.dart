import 'package:flash_cart/screens/home/beauty_screen.dart';
import 'package:flash_cart/screens/home/electronics_screen.dart';
import 'package:flash_cart/screens/home/fashion_screen.dart';
import 'package:flash_cart/screens/home/gifting_Screen.dart';
import 'package:flash_cart/screens/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Navigation extends StatefulWidget {
  const Navigation({super.key});

  @override
  State<Navigation> createState() => _NavigationState();
}

class _NavigationState extends State<Navigation> {
  int currentindex = 0;
  final List<Widget> pages = [
    HomeScreen(),
    FashionScreen(),
    ElectronicsScreen(),
    BeautyScreen(),
    GiftingScreen(),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: DefaultTabController(
        length: 5,

        child: Stack(
          children: [

            /// PAGE TRANSITION
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),


              transitionBuilder: (child, animation) {
                return FadeTransition(
                  opacity: Tween<double>(
                    begin: 0,

                    end: 1,
                  ).animate(animation),

                  child: child,
                );
              },

              child: Container(
                key: ValueKey(currentindex),
                child: pages[currentindex],
              ),
            ),

            /// FLOATING TAB BAR
            Positioned(
              top: 210,
              left: 0,
              right: 0,

              child: TabBar(
                splashFactory: NoSplash.splashFactory,

                overlayColor: WidgetStatePropertyAll(
                  Colors.transparent,
                ),

                indicatorPadding: const EdgeInsets.symmetric(
                  horizontal: -8,
                ),

                indicatorColor: const Color(0xFFA526C3),
                indicatorWeight: 5,

                onTap: (index) {
                  setState(() {
                    currentindex = index;
                  });
                },

                tabs: [

                  /// HOME
                  SizedBox(
                    height: 75,

                    child: Tab(
                      child: Column(
                        children: [

                          Padding(
                            padding: const EdgeInsets.all(8.0),

                            child: AnimatedScale(
                              duration: const Duration(
                                milliseconds: 300,
                              ),

                              scale: currentindex == 0 ? 1.3 : 1.2,

                              child: SvgPicture.asset(
                                currentindex == 0
                                    ? 'assets/images/icon/ForYou.svg'
                                    : 'assets/images/icon/ForYou 1-2.svg',

                                height: 40,
                                width: 40,
                              ),
                            ),
                          ),

                          Text(
                            "For You",
                            maxLines: 1, overflow: TextOverflow.visible, softWrap: false,

                            style: TextStyle(
                              fontSize: 13,
                              fontFamily: "Poppins",
                              fontWeight: FontWeight.w600,

                              color: currentindex == 0
                                  ? Colors.black
                                  : const Color(0x80000000),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// FASHION
                  SizedBox(
                    height: 75,

                    child: Tab(
                      child: Column(
                        children: [

                          Padding(
                            padding: const EdgeInsets.all(8.0),

                            child: AnimatedScale(
                              duration: const Duration(
                                milliseconds: 300,
                              ),

                              scale: currentindex == 1 ? 1.3 : 1.2,

                              child: SvgPicture.asset(
                                currentindex == 1
                                    ? 'assets/images/icon/Fashion.svg'
                                    : 'assets/images/icon/Fashion 1-2.svg',

                                height: 40,
                                width: 40,
                              ),
                            ),
                          ),

                          Text(
                            "Fashion",
                            maxLines: 1, overflow: TextOverflow.visible, softWrap: false,

                            style: TextStyle(
                              fontSize: 13,
                              fontFamily: "Poppins",
                              fontWeight: FontWeight.w600,

                              color: currentindex == 1
                                  ? Colors.black
                                  : const Color(0x80000000),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// GADGETS
                  SizedBox(
                    height: 75,

                    child: Tab(
                      child: Column(
                        children: [

                          Padding(
                            padding: const EdgeInsets.all(8.0),

                            child: AnimatedScale(
                              duration: const Duration(
                                milliseconds: 300,
                              ),

                              scale: currentindex == 2 ? 1.3 : 1.2,

                              child: SvgPicture.asset(
                                currentindex == 2
                                    ? 'assets/images/icon/Gadgets.svg'
                                    : 'assets/images/icon/Gadgets 1-2.svg',

                                height: 40,
                                width: 40,
                              ),
                            ),
                          ),

                          Text(
                            "Gadgets",
                            maxLines: 1, overflow: TextOverflow.visible, softWrap: false,

                            style: TextStyle(
                              fontSize: 13,
                              fontFamily: "Poppins",
                              fontWeight: FontWeight.w600,

                              color: currentindex == 2
                                  ? Colors.black
                                  : const Color(0x80000000),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// BEAUTY
                  SizedBox(
                    height: 75,

                    child: Tab(
                      child: Column(
                        children: [

                          Padding(
                            padding: const EdgeInsets.all(8.0),

                            child: AnimatedScale(
                              duration: const Duration(
                                milliseconds: 300,
                              ),

                              scale: currentindex == 3 ? 1.3 : 1.2,

                              child: SvgPicture.asset(
                                currentindex == 3
                                    ? 'assets/images/icon/Beauty.svg'
                                    : 'assets/images/icon/Beauty 1-2.svg',

                                height: 40,
                                width: 40,
                              ),
                            ),
                          ),

                          Text(
                            "Beauty",
                            maxLines: 1, overflow: TextOverflow.visible, softWrap: false,

                            style: TextStyle(
                              fontSize: 13,
                              fontFamily: "Poppins",
                              fontWeight: FontWeight.w600,

                              color: currentindex == 3
                                  ? Colors.black
                                  : const Color(0x80000000),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// GIFTING
                  SizedBox(
                    height: 75,

                    child: Tab(
                      child: Column(
                        children: [

                          Padding(
                            padding: const EdgeInsets.all(8.0),

                            child: AnimatedScale(
                              duration: const Duration(
                                milliseconds: 300,
                              ),

                              scale: currentindex == 4 ? 1.3 : 1.2,

                              child: SvgPicture.asset(
                                currentindex == 4
                                    ? 'assets/images/icon/Gift.svg'
                                    : 'assets/images/icon/Gift 1-2.svg',

                                height: 40,
                                width: 40,
                              ),
                            ),
                          ),

                          Text(
                            "Gifting",
                            maxLines: 1, overflow: TextOverflow.visible, softWrap: false,

                            style: TextStyle(
                              fontSize: 13,
                              fontFamily: "Poppins",
                              fontWeight: FontWeight.w600,

                              color: currentindex == 4
                                  ? Colors.black
                                  : const Color(0x80000000),
                            ),
                          ),
                        ],
                      ),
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
