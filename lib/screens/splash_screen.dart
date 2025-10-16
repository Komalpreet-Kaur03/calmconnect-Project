import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    Future.delayed(const Duration(seconds: 8), () {
      Navigator.pushReplacementNamed(context, '/login');
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🌳 Background Environment Image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  "https://images.unsplash.com/photo-1506744038136-46273834b3fb?ixlib=rb-4.0.3&auto=format&fit=crop&w=1400&q=80",
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🌫️ Gradient Overlay (softens background)
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.4),
                  Colors.black.withOpacity(0.2),
                  Colors.transparent,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // 🌊 Ripple + Logo + Text
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Ripple Circles
                    for (int i = 3; i >= 1; i--)
                      Container(
                        width: 120 + (_controller.value * 160 * i),
                        height: 120 + (_controller.value * 160 * i),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withOpacity(
                                (1 - _controller.value) / i),
                            width: 2,
                          ),
                        ),
                      ),

                    // 🌿 Logo + Text
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Nature Logo
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.white.withOpacity(0.6),
                                blurRadius: 25,
                                spreadRadius: 4,
                              ),
                            ],
                          ),
                          child: Image.network(
                            "https://cdn-icons-png.flaticon.com/512/2917/2917995.png",
                            height: 120,
                          ),
                        ),
                        const SizedBox(height: 25),

                        // Gradient Shimmer Text
                        ShaderMask(
                          shaderCallback: (bounds) {
                            return LinearGradient(
                              colors: [
                                const Color(0xFF56ab2f), // Green
                                const Color(0xFFffe259), // Yellow
                                const Color(0xFFd299c2), // Pink
                                const Color(0xFFb49dee), // Lavender
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              transform: GradientRotation(
                                  _controller.value * 6.28),
                            ).createShader(bounds);
                          },
                          child: const Text(
                            "Mental Health Chat App",
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 1.5,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),

                        const SizedBox(height: 15),

                        // Tagline
                        Opacity(
                          opacity: 0.6 + (_controller.value * 0.4),
                          child: const Text(
                            "🌱 Connect • Heal • Grow Together 🕊️",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              letterSpacing: 1.2,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),

                        const SizedBox(height: 30),

                        // Loading Dots
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(3, (index) {
                            double opacity =
                            (index == (_controller.value * 3).floor() % 3)
                                ? 1.0
                                : 0.3;
                            return Container(
                              margin:
                              const EdgeInsets.symmetric(horizontal: 4),
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(opacity),
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
