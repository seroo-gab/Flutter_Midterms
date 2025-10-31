import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Royal Greeting Hall',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0039A6)),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const RoyalGreetingPage(),
    );
  }
}

class RoyalGreetingPage extends StatefulWidget {
  const RoyalGreetingPage({super.key});

  @override
  State<RoyalGreetingPage> createState() => _RoyalGreetingPageState();
}

class _RoyalGreetingPageState extends State<RoyalGreetingPage>
    with TickerProviderStateMixin {
  final TextEditingController _nameController = TextEditingController();
  String _greetingName = '';
  bool _showGreeting = false;
  String? _errorMessage;
  late AnimationController _greetingAnimationController;
  late AnimationController _floatingAnimationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;
  late Animation<double> _floatAnimation;


  static const Color royalBlueDeep = Color(0xFF002D72);
  static const Color royalBlue = Color(0xFF0039A6);
  static const Color royalBlueMedium = Color(0xFF1E5BA8);
  static const Color royalBlueLight = Color(0xFF4A7FBB);
  static const Color royalBlueVeryLight = Color(0xFFE3EDF7);

  static const Color royalGoldDeep = Color(0xFFB8860B);
  static const Color royalGold = Color(0xFFDAA520);
  static const Color royalGoldMedium = Color(0xFFFFD700);
  static const Color royalGoldLight = Color(0xFFFFE55C);
  static const Color royalGoldVeryLight = Color(0xFFFFF9E6);

  @override
  void initState() {
    super.initState();
    
    _greetingAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _floatingAnimationController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _greetingAnimationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _slideAnimation = Tween<double>(begin: 50.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _greetingAnimationController,
        curve: const Interval(0.3, 1.0, curve: Curves.elasticOut),
      ),
    );

    _floatAnimation = Tween<double>(begin: -10.0, end: 10.0).animate(
      CurvedAnimation(
        parent: _floatingAnimationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _greetingAnimationController.dispose();
    _floatingAnimationController.dispose();
    super.dispose();
  }

  bool _isValidName(String name) {
    final RegExp nameRegex = RegExp(r'^[a-zA-Z\s]+$');
    return nameRegex.hasMatch(name);
  }

  void _generateGreeting() {
    final String inputName = _nameController.text.trim();

    setState(() {
      _errorMessage = null;
      _showGreeting = false;
    });

    if (inputName.isEmpty) {
      setState(() {
        _errorMessage = 'Please enter your name';
      });
      return;
    }

    if (!_isValidName(inputName)) {
      setState(() {
        _errorMessage = 'Name should only contain letters and spaces';
      });
      return;
    }

    setState(() {
      _greetingName = inputName;
      _showGreeting = true;
      _errorMessage = null;
    });
    _greetingAnimationController.forward(from: 0.0);
  }

  Widget _buildOrnament(double size, {bool flip = false}) {
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.rotationY(flip ? math.pi : 0),
      child: CustomPaint(
        size: Size(size, size),
        painter: OrnamentPainter(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topCenter,
            radius: 1.5,
            colors: [
              royalBlueMedium,
              royalBlue,
              royalBlueDeep,
            ],
          ),
        ),
        child: Stack(
          children: [
            // Decorative stars
            ...List.generate(20, (index) {
              final screenWidth = MediaQuery.of(context).size.width;
              final screenHeight = MediaQuery.of(context).size.height;
              return Positioned(
                left: (index * 47) % screenWidth,
                top: (index * 73) % screenHeight,
                child: AnimatedBuilder(
                  animation: _floatingAnimationController,
                  builder: (context, child) {
                    return Opacity(
                      opacity: 0.3 + (math.sin(index + _floatingAnimationController.value * math.pi * 2) * 0.3),
                      child: Text(
                        '✨',
                        style: TextStyle(
                          fontSize: 16 + (index % 3) * 8.0,
                        ),
                      ),
                    );
                  },
                ),
              );
            }),

            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Royal crown with floating animation
                    AnimatedBuilder(
                      animation: _floatAnimation,
                      builder: (context, child) {
                        return Transform.translate(
                          offset: Offset(0, _floatAnimation.value),
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [
                                  royalGoldMedium.withOpacity(0.3),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                            child: const Text(
                              '👑',
                              style: TextStyle(fontSize: 60),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),

                    // Ornamental divider
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildOrnament(30),
                        const SizedBox(width: 12),
                        Container(
                          width: 60,
                          height: 2,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                royalGoldDeep,
                                royalGoldMedium,
                                royalGoldDeep,
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        _buildOrnament(30, flip: true),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Royal title
                    const Text(
                      'ROYAL',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w300,
                        color: royalGoldLight,
                        letterSpacing: 6,
                      ),
                    ),
                    const Text(
                      'GREETING HALL',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: royalGoldMedium,
                        letterSpacing: 3,
                        shadows: [
                          Shadow(
                            color: royalGoldDeep,
                            offset: Offset(2, 2),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Please announce yourself',
                      style: TextStyle(
                        fontSize: 13,
                        color: royalGoldVeryLight,
                        fontStyle: FontStyle.italic,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Royal scroll card
                    Flexible(
                      child: Container(
                        constraints: const BoxConstraints(maxWidth: 420),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.4),
                              blurRadius: 20,
                              spreadRadius: 3,
                              offset: const Offset(0, 10),
                            ),
                            BoxShadow(
                              color: royalGoldDeep.withOpacity(0.3),
                              blurRadius: 30,
                              spreadRadius: -5,
                              offset: const Offset(0, 0),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            // Main card
                            Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Colors.white,
                                    royalGoldVeryLight,
                                    Colors.white,
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(28),
                                border: Border.all(
                                  width: 3,
                                  color: royalGold,
                                ),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Decorative header
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        width: 40,
                                        height: 2,
                                        color: royalBlue,
                                      ),
                                      const Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 10),
                                        child: Text(
                                          '◈',
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: royalGold,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: 40,
                                        height: 2,
                                        color: royalBlue,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 20),

                                  // TextField
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      boxShadow: [
                                        BoxShadow(
                                          color: royalBlue.withOpacity(0.1),
                                          blurRadius: 8,
                                          offset: const Offset(0, 3),
                                        ),
                                      ],
                                    ),
                                    child: TextField(
                                      controller: _nameController,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w600,
                                        color: royalBlueDeep,
                                        letterSpacing: 1,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: 'Your Noble Name',
                                        hintStyle: TextStyle(
                                          color: Colors.grey[400],
                                          fontWeight: FontWeight.w400,
                                          fontSize: 18,
                                          letterSpacing: 0.5,
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(16),
                                          borderSide: BorderSide(
                                            color: _errorMessage != null
                                                ? Colors.red
                                                : royalBlue,
                                            width: 2.5,
                                          ),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(16),
                                          borderSide: BorderSide(
                                            color: _errorMessage != null
                                                ? Colors.red
                                                : royalBlue,
                                            width: 2.5,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(16),
                                          borderSide: BorderSide(
                                            color: _errorMessage != null
                                                ? Colors.red
                                                : royalGold,
                                            width: 3,
                                          ),
                                        ),
                                        filled: true,
                                        fillColor: _errorMessage != null
                                            ? Colors.red[50]
                                            : Colors.white,
                                        contentPadding: const EdgeInsets.symmetric(
                                          horizontal: 20,
                                          vertical: 16,
                                        ),
                                      ),
                                      onSubmitted: (_) => _generateGreeting(),
                                      onChanged: (_) {
                                        if (_errorMessage != null) {
                                          setState(() {
                                            _errorMessage = null;
                                          });
                                        }
                                      },
                                    ),
                                  ),

                                  // Error message
                                  if (_errorMessage != null)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 12),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 10,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.red[50],
                                          borderRadius: BorderRadius.circular(10),
                                          border: Border.all(
                                            color: Colors.red[300]!,
                                            width: 1,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(
                                              Icons.warning_amber_rounded,
                                              color: Colors.red,
                                              size: 18,
                                            ),
                                            const SizedBox(width: 8),
                                            Flexible(
                                              child: Text(
                                                _errorMessage!,
                                                style: const TextStyle(
                                                  color: Colors.red,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),

                                  const SizedBox(height: 20),

                                  // Royal button
                                  Container(
                                    width: double.infinity,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          royalGoldLight,
                                          royalGoldMedium,
                                          royalGold,
                                          royalGoldDeep,
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(16),
                                      boxShadow: [
                                        BoxShadow(
                                          color: royalGoldDeep.withOpacity(0.6),
                                          blurRadius: 12,
                                          spreadRadius: 1,
                                          offset: const Offset(0, 5),
                                        ),
                                      ],
                                    ),
                                    child: ElevatedButton(
                                      onPressed: _generateGreeting,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.transparent,
                                        shadowColor: Colors.transparent,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(16),
                                        ),
                                      ),
                                      child: const Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.auto_awesome,
                                            color: Colors.white,
                                            size: 22,
                                          ),
                                          SizedBox(width: 10),
                                          Text(
                                            'ANNOUNCE',
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                              letterSpacing: 2.5,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  // Decorative footer
                                  const SizedBox(height: 20),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        width: 40,
                                        height: 2,
                                        color: royalBlue,
                                      ),
                                      const Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 10),
                                        child: Text(
                                          '◈',
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: royalGold,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: 40,
                                        height: 2,
                                        color: royalBlue,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            // Corner ornaments
                            Positioned(
                              top: 12,
                              left: 12,
                              child: _buildOrnament(24),
                            ),
                            Positioned(
                              top: 12,
                              right: 12,
                              child: _buildOrnament(24, flip: true),
                            ),
                            Positioned(
                              bottom: 12,
                              left: 12,
                              child: Transform.rotate(
                                angle: math.pi,
                                child: _buildOrnament(24),
                              ),
                            ),
                            Positioned(
                              bottom: 12,
                              right: 12,
                              child: Transform.rotate(
                                angle: math.pi,
                                child: _buildOrnament(24, flip: true),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Greeting display
                    if (_showGreeting) ...[
                      const SizedBox(height: 20),
                      AnimatedBuilder(
                        animation: _greetingAnimationController,
                        builder: (context, child) {
                          return Opacity(
                            opacity: _fadeAnimation.value,
                            child: Transform.translate(
                              offset: Offset(0, _slideAnimation.value),
                              child: Container(
                                constraints: const BoxConstraints(maxWidth: 420),
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      royalGoldVeryLight,
                                      Colors.white,
                                      royalGoldVeryLight,
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: royalGoldMedium,
                                    width: 3,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: royalGoldMedium.withOpacity(0.5),
                                      blurRadius: 25,
                                      spreadRadius: 3,
                                    ),
                                  ],
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text('✨', style: TextStyle(fontSize: 24)),
                                        SizedBox(width: 8),
                                        Text('👑', style: TextStyle(fontSize: 32)),
                                        SizedBox(width: 8),
                                        Text('✨', style: TextStyle(fontSize: 24)),
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 10,
                                      ),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            royalBlue.withOpacity(0.1),
                                            royalBlueLight.withOpacity(0.1),
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: royalBlue.withOpacity(0.3),
                                          width: 1.5,
                                        ),
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Text(
                                            'WELCOME',
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: royalBlue,
                                              letterSpacing: 3,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          RichText(
                                            textAlign: TextAlign.center,
                                            text: TextSpan(
                                              style: const TextStyle(
                                                fontSize: 28,
                                                fontWeight: FontWeight.bold,
                                                height: 1.2,
                                              ),
                                              children: [
                                                const TextSpan(
                                                  text: 'Hello, ',
                                                  style: TextStyle(
                                                    color: royalBlueDeep,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: _greetingName,
                                                  style: const TextStyle(
                                                    color: royalGoldDeep,
                                                    fontWeight: FontWeight.w900,
                                                    shadows: [
                                                      Shadow(
                                                        color: royalGold,
                                                        offset: Offset(1, 1),
                                                        blurRadius: 2,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                const TextSpan(
                                                  text: '!',
                                                  style: TextStyle(
                                                    color: royalBlueDeep,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 6,
                                            ),
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                colors: [
                                                  royalGold.withOpacity(0.2),
                                                  royalGoldLight.withOpacity(0.2),
                                                ],
                                              ),
                                              borderRadius: BorderRadius.circular(10),
                                            ),
                                            child: const Text(
                                              'It is an honor to meet you',
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: royalBlueDeep,
                                                fontStyle: FontStyle.italic,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    const Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text('⚜️', style: TextStyle(fontSize: 18)),
                                        SizedBox(width: 12),
                                        Text('🎭', style: TextStyle(fontSize: 18)),
                                        SizedBox(width: 12),
                                        Text('⚜️', style: TextStyle(fontSize: 18)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Custom painter for ornamental decorations
class OrnamentPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0xFFFFD700),
          Color(0xFFDAA520),
          Color(0xFFB8860B),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final path = Path();
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Create decorative flourish pattern
    for (int i = 0; i < 4; i++) {
      final angle = (i * math.pi / 2);
      final x = center.dx + radius * 0.8 * math.cos(angle);
      final y = center.dy + radius * 0.8 * math.sin(angle);
      
      path.moveTo(center.dx, center.dy);
      path.quadraticBezierTo(
        center.dx + radius * 0.4 * math.cos(angle),
        center.dy + radius * 0.4 * math.sin(angle),
        x,
        y,
      );
    }

    canvas.drawPath(path, paint);
    
    // Center jewel
    canvas.drawCircle(
      center,
      radius * 0.2,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
