import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart' as cs;

void main() {
  runApp(SampleCarousel());
}

class SampleCarousel extends StatefulWidget {
  @override
  _SampleCarouselState createState() => _SampleCarouselState();
}

class _SampleCarouselState extends State<SampleCarousel> {
  final cs.CarouselSliderController _carouselController =
      cs.CarouselSliderController();
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(scaffoldBackgroundColor: Colors.white),
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Image.asset(
            '/ADAD.png', // Ensure correct path
            fit: BoxFit.fitHeight,
            height: MediaQuery.of(context).size.height / 8,
          ),
          toolbarHeight: MediaQuery.of(context).size.height / 8,
          backgroundColor: const Color.fromARGB(255, 22, 111, 194),
        ),
        body: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              children: [
                // Carousel Slider
                SizedBox(
                  height: MediaQuery.of(context).size.height / 2.5,
                  width: MediaQuery.of(context).size.width,
                  child: cs.CarouselSlider(
                    carouselController: _carouselController,
                    items: [
                      _buildSlide('assets/IMG_20240708_094205_810.jpg'),
                      _buildSlide('assets/IMG_20240716_084123_505.jpg'),
                      _buildSlide('assets/IMG_20240716_084129_536.jpg'),
                      _buildSlide('assets/IMG_20240721_124647_895.jpg'),
                      _buildSlide('assets/Sirajjjjj.jpg'),
                      _buildSlide('assets/Sirajjshhhh.jpg'),
                      _buildSlide('assets/BJasprit.jpg'),
                      _buildSlide('assets/The fav trio.jpg'),
                    ],
                    options: cs.CarouselOptions(
                      autoPlay: true,
                      height: MediaQuery.of(context).size.height * 0.25,
                      pauseAutoPlayOnManualNavigate: true,
                      aspectRatio: 16 / 9,
                      autoPlayCurve: Curves.fastOutSlowIn,
                      autoPlayAnimationDuration: Duration(milliseconds: 1000),
                      viewportFraction: 0.18,
                      onPageChanged: (index, reason) {
                        setState(() {
                          _currentIndex = index;
                        });
                      },
                    ),
                  ),
                ),

                // Image & Open Button
                Stack(
                  children: [
                    Container(
                      height: MediaQuery.of(context).size.height * 0.4,
                      width: MediaQuery.of(context).size.width,
                      child: Image.asset(
                        'assets/IMG_20240716_084123_505.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: MediaQuery.of(context).size.height * 0.17,
                      left: MediaQuery.of(context).size.width * 0.47,

                      // 🔹 FIX: Use Builder to provide correct context for showDialog
                      child: Builder(
                        builder: (context) => ElevatedButton(
                          style: ButtonStyle(
                            shadowColor:
                                MaterialStateProperty.all(Colors.black),
                            shape: MaterialStateProperty.all<
                                RoundedRectangleBorder>(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            backgroundColor: MaterialStateProperty.all(
                                Color.fromARGB(255, 255, 255, 255)),
                          ),
                          onPressed: () {
                            CustomDialog.show(context);
                            // Navigator.of(context).pop();
                          },
                          child: Text(
                            "Open",
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // Gradient Overlays (Left & Right)
            _buildGradientOverlay(left: true),
            _buildGradientOverlay(left: false),

            // Left Navigation Button
            _buildNavButton(
              icon: Icons.arrow_back_ios_new,
              alignment: Alignment.centerLeft,
              onPressed: () {
                _carouselController.previousPage(
                  duration: Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                );
              },
            ),

            // Right Navigation Button
            _buildNavButton(
              icon: Icons.arrow_forward_ios,
              alignment: Alignment.centerRight,
              onPressed: () {
                _carouselController.nextPage(
                  duration: Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // Function to build each image slide
  Widget _buildSlide(String assetPath) {
    return Container(
      margin: EdgeInsets.all(MediaQuery.of(context).size.width * 0.0025),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        color: Colors.black,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.0),
        child: Image.asset(
          assetPath,
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Center(
              child: Text(
                "Error loading image",
                style: TextStyle(color: Colors.red, fontSize: 14),
              ),
            );
          },
        ),
      ),
    );
  }

  // Function to create navigation buttons
  Widget _buildNavButton(
      {required IconData icon,
      required Alignment alignment,
      required VoidCallback onPressed}) {
    return Positioned(
      left: alignment == Alignment.centerLeft ? 10 : null,
      right: alignment == Alignment.centerRight ? 10 : null,
      top: (MediaQuery.of(context).size.height) * 1 / 6,
      child: Container(
        height: 42,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 20,
              spreadRadius: 5,
            ),
          ],
          color: Colors.white,
          borderRadius: BorderRadius.circular(500),
        ),
        child: IconButton(
          alignment: Alignment.center,
          icon: Icon(icon, color: Colors.black),
          onPressed: onPressed,
        ),
      ),
    );
  }

  // Function to create gradient overlay
  Widget _buildGradientOverlay({required bool left}) {
    return Positioned(
      left: left ? 0 : null,
      right: left ? null : 0,
      top: MediaQuery.of(context).size.height / 13.5,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.25,
        width: MediaQuery.of(context).size.width * 0.15,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: left
                ? [
                    Color.fromARGB(220, 255, 255, 255),
                    Color.fromARGB(0, 255, 255, 255)
                  ]
                : [
                    Color.fromARGB(0, 255, 255, 255),
                    Color.fromARGB(220, 255, 255, 255)
                  ],
            begin: FractionalOffset(0.0, 0.0),
            end: FractionalOffset(0.8, 0.0),
            stops: [0.0, 1.0],
            tileMode: TileMode.clamp,
          ),
        ),
      ),
    );
  }
}

// Custom Dialog Class
class CustomDialog {
  static void show(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            color: Colors.white,
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.9,
                  width: MediaQuery.of(context).size.width * 0.506,
                  child: Container(
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// import 'package:flutter/material.dart';

// void main() {
//   runApp(SampleCarousel());
// }

// class SampleCarousel extends StatefulWidget {
//   @override
//   _SampleCarouselState createState() => _SampleCarouselState();
// }

// class _SampleCarouselState extends State<SampleCarousel> {
//   final List<String> images = [
//     'assets/IMG_20240708_094205_810.jpg',
//     'assets/IMG_20240716_084123_505.jpg',
//     'assets/IMG_20240716_084129_536.jpg',
//     'assets/IMG_20240721_124647_895.jpg',
//     'assets/Sirajjjjj.jpg',
//     'assets/Sirajjshhhh.jpg',
//     'assets/BJasprit.jpg',
//     'assets/The fav trio.jpg',
//   ];

//   late PageController _pageController;
//   int _currentIndex = 0;
//   bool _isForward = true; // Direction flag

//   @override
//   void initState() {
//     super.initState();
//     _pageController = PageController();
//     _startAutoScroll();
//   }

//   void _startAutoScroll() async {
//     while (mounted) {
//       await Future.delayed(Duration(seconds: 2));

//       setState(() {
//         if (_isForward) {
//           if (_currentIndex < images.length - 1) {
//             _currentIndex++;
//           } else {
//             _isForward = false;
//             _currentIndex--;
//           }
//         } else {
//           if (_currentIndex > 0) {
//             _currentIndex--;
//           } else {
//             _isForward = true;
//             _currentIndex++;
//           }
//         }
//       });

//       _pageController.animateToPage(
//         _currentIndex,
//         duration: Duration(milliseconds: 1000),
//         curve: Curves.easeInOut,
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       theme: ThemeData(scaffoldBackgroundColor: Colors.white),
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         appBar: AppBar(
//           centerTitle: true,
//           title: Image.asset(
//             'assets/ADAD.png',
//             fit: BoxFit.fitHeight,
//             height: MediaQuery.of(context).size.height / 8,
//           ),
//           toolbarHeight: MediaQuery.of(context).size.height / 8,
//           backgroundColor: const Color.fromARGB(255, 22, 111, 194),
//         ),
//         body: Stack(
//           alignment: Alignment.center,
//           children: [
//             Column(
//               children: [
//                 // Image Carousel
//                 SizedBox(
//                   height: MediaQuery.of(context).size.height / 2.5,
//                   width: MediaQuery.of(context).size.width,
//                   child: PageView.builder(
//                     controller: _pageController,
//                     itemCount: images.length,
//                     onPageChanged: (index) {
//                       setState(() {
//                         _currentIndex = index;
//                       });
//                     },
//                     itemBuilder: (context, index) {
//                       return _buildSlide(images[index]);
//                     },
//                   ),
//                 ),

//                 // Image & Open Button
//                 Stack(
//                   children: [
//                     Container(
//                       height: MediaQuery.of(context).size.height * 0.4,
//                       width: MediaQuery.of(context).size.width,
//                       child: Image.asset(
//                         'assets/IMG_20240716_084123_505.jpg',
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                     Positioned(
//                       top: MediaQuery.of(context).size.height * 0.17,
//                       left: MediaQuery.of(context).size.width * 0.47,
//                       child: Builder(
//                         builder: (context) => ElevatedButton(
//                           style: ButtonStyle(
//                             shadowColor:
//                                 MaterialStateProperty.all(Colors.black),
//                             shape: MaterialStateProperty.all<
//                                 RoundedRectangleBorder>(
//                               RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(6),
//                               ),
//                             ),
//                             backgroundColor: MaterialStateProperty.all(
//                                 Color.fromARGB(255, 255, 255, 255)),
//                           ),
//                           onPressed: () {
//                             CustomDialog.show(context);
//                           },
//                           child: Text(
//                             "Open",
//                             style: TextStyle(color: Colors.black),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),

//             // Gradient Overlays (Left & Right)
//             _buildGradientOverlay(left: true),
//             _buildGradientOverlay(left: false),

//             // Left Navigation Button
//             _buildNavButton(
//               icon: Icons.arrow_back_ios_new,
//               alignment: Alignment.centerLeft,
//               onPressed: () {
//                 if (_currentIndex > 0) {
//                   setState(() {
//                     _currentIndex--;
//                   });
//                   _pageController.animateToPage(
//                     _currentIndex,
//                     duration: Duration(milliseconds: 400),
//                     curve: Curves.easeInOut,
//                   );
//                 }
//               },
//             ),

//             // Right Navigation Button
//             _buildNavButton(
//               icon: Icons.arrow_forward_ios,
//               alignment: Alignment.centerRight,
//               onPressed: () {
//                 if (_currentIndex < images.length - 1) {
//                   setState(() {
//                     _currentIndex++;
//                   });
//                   _pageController.animateToPage(
//                     _currentIndex,
//                     duration: Duration(milliseconds: 400),
//                     curve: Curves.easeInOut,
//                   );
//                 }
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Function to build each image slide
//   Widget _buildSlide(String assetPath) {
//     return Container(
//       margin: EdgeInsets.all(MediaQuery.of(context).size.width * 0.0025),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(8.0),
//         color: Colors.black,
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(8.0),
//         child: Image.asset(
//           assetPath,
//           width: double.infinity,
//           height: double.infinity,
//           fit: BoxFit.cover,
//           errorBuilder: (context, error, stackTrace) {
//             return const Center(
//               child: Text(
//                 "Error loading image",
//                 style: TextStyle(color: Colors.red, fontSize: 14),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }

//   // Function to create navigation buttons
//   Widget _buildNavButton(
//       {required IconData icon,
//       required Alignment alignment,
//       required VoidCallback onPressed}) {
//     return Positioned(
//       left: alignment == Alignment.centerLeft ? 10 : null,
//       right: alignment == Alignment.centerRight ? 10 : null,
//       top: (MediaQuery.of(context).size.height) * 1 / 6,
//       child: Container(
//         height: 42,
//         decoration: BoxDecoration(
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.2),
//               blurRadius: 20,
//               spreadRadius: 5,
//             ),
//           ],
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(500),
//         ),
//         child: IconButton(
//           alignment: Alignment.center,
//           icon: Icon(icon, color: Colors.black),
//           onPressed: onPressed,
//         ),
//       ),
//     );
//   }

//   // Function to create gradient overlay
//   Widget _buildGradientOverlay({required bool left}) {
//     return Positioned(
//       left: left ? 0 : null,
//       right: left ? null : 0,
//       top: MediaQuery.of(context).size.height / 13.5,
//       child: Container(
//         height: MediaQuery.of(context).size.height * 0.25,
//         width: MediaQuery.of(context).size.width * 0.15,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: left
//                 ? [
//                     Color.fromARGB(220, 255, 255, 255),
//                     Color.fromARGB(0, 255, 255, 255)
//                   ]
//                 : [
//                     Color.fromARGB(0, 255, 255, 255),
//                     Color.fromARGB(220, 255, 255, 255)
//                   ],
//             begin: FractionalOffset(0.0, 0.0),
//             end: FractionalOffset(0.8, 0.0),
//             stops: [0.0, 1.0],
//             tileMode: TileMode.clamp,
//           ),
//         ),
//       ),
//     );
//   }
// }

// // Custom Dialog Class
// class CustomDialog {
//   static void show(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return Dialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           child: Container(
//             width: MediaQuery.of(context).size.width * 0.8,
//             height: MediaQuery.of(context).size.height * 0.9,
//           ),
//         );
//       },
//     );
//   }
// }
