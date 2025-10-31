import 'package:flutter/material.dart';

void main() {
  runApp(const MatrixApp());
}

class MatrixApp extends StatelessWidget {
  const MatrixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Matrix Portal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0D0208),
        primaryColor: const Color(0xFF00FF41),
        fontFamily: 'Courier',
      ),
      home: const WelcomeScreen(),
    );
  }
}

// Screen 1: Welcome Page
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF0D0208),
              const Color(0xFF001a00),
              const Color(0xFF0D0208),
            ],
          ),
        ),
        child: Center(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ScaleTransition(
                  scale: _scaleAnimation,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: const Color(0xFF00FF41),
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF00FF41).withOpacity(0.3),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: const Text(
                      'MATRIX PORTAL',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF00FF41),
                        letterSpacing: 4,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                SlideTransition(
                  position: _slideAnimation,
                  child: _buildGlitchText(
                    'Welcome, User',
                    const TextStyle(
                      fontSize: 24,
                      color: Color(0xFF39FF14),
                      letterSpacing: 2,
                    ),
                  ),
                ),
                const SizedBox(height: 60),
                SlideTransition(
                  position: _slideAnimation,
                  child: _MatrixButton(
                    text: 'ENTER THE MATRIX',
                    onPressed: () {
                      Navigator.push(
                        context,
                        _createRoute(const FormScreen()),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGlitchText(String text, TextStyle style) {
    return Stack(
      children: [
        Text(text, style: style),
        Positioned(
          left: 2,
          top: 2,
          child: Text(
            text,
            style: style.copyWith(
              color: const Color(0xFF00FF41).withOpacity(0.3),
            ),
          ),
        ),
      ],
    );
  }
}

// Screen 2: Form Page
class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _emailController = TextEditingController();

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(-0.5, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _emailController.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context,
        _createRoute(
          DisplayScreen(
            name: _nameController.text,
            age: _ageController.text,
            email: _emailController.text,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF0D0208),
              const Color(0xFF003300),
              const Color(0xFF0D0208),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildHeader(),
                          const SizedBox(height: 40),
                          _buildTextField(
                            controller: _nameController,
                            label: 'NAME',
                            icon: Icons.person_outline,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Name is required';
                              }
                              if (RegExp(r'[0-9!@#$%^&*(),?":{}|<>]').hasMatch(value)) {
                                return 'Name cannot contain numbers or special characters';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 20),
                          _buildTextField(
                            controller: _ageController,
                            label: 'AGE',
                            icon: Icons.calendar_today_outlined,
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Age is required';
                              }
                              if (RegExp(r'[a-zA-Z!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
                                return 'Age cannot contain letters or special characters';
                              }
                              final age = int.tryParse(value);
                              if (age == null) {
                                return 'Enter a valid number';
                              }
                              if (age < 0) {
                                return 'Age cannot be negative';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 20),
                          _buildTextField(
                            controller: _emailController,
                            label: 'EMAIL',
                            icon: Icons.email_outlined,
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Email is required';
                              }
                              if (!value.contains('@')) {
                                return 'Email must contain @ symbol';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 40),
                          _MatrixButton(
                            text: 'SUBMIT',
                            onPressed: _submitForm,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFF00FF41), width: 2),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF00FF41).withOpacity(0.2),
                blurRadius: 15,
              ),
            ],
          ),
          child: const Text(
            'DATA ENTRY',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF00FF41),
              letterSpacing: 3,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          '> Enter your credentials',
          style: TextStyle(
            fontSize: 14,
            color: const Color(0xFF39FF14).withOpacity(0.7),
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF00FF41).withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00FF41).withOpacity(0.1),
            blurRadius: 10,
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        style: const TextStyle(
          color: Color(0xFF00FF41),
          fontSize: 16,
        ),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            color: const Color(0xFF39FF14).withOpacity(0.7),
            letterSpacing: 2,
          ),
          prefixIcon: Icon(icon, color: const Color(0xFF00FF41)),
          filled: true,
          fillColor: const Color(0xFF001a00).withOpacity(0.3),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(16),
          errorStyle: const TextStyle(
            color: Color(0xFFFF3333),
          ),
        ),
        validator: validator,
      ),
    );
  }
}

// Screen 3: Display Page
class DisplayScreen extends StatefulWidget {
  final String name;
  final String age;
  final String email;

  const DisplayScreen({
    super.key,
    required this.name,
    required this.age,
    required this.email,
  });

  @override
  State<DisplayScreen> createState() => _DisplayScreenState();
}

class _DisplayScreenState extends State<DisplayScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _pulseController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    _pulseAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.5,
            colors: [
              const Color(0xFF003300),
              const Color(0xFF001a00),
              const Color(0xFF0D0208),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ScaleTransition(
                      scale: _scaleAnimation,
                      child: _buildHeader(),
                    ),
                    const SizedBox(height: 50),
                    _buildDataCard(),
                    const SizedBox(height: 40),
                    FadeTransition(
                      opacity: _pulseAnimation,
                      child: Text(
                        '> ACCESS GRANTED',
                        style: TextStyle(
                          fontSize: 16,
                          color: const Color(0xFF39FF14).withOpacity(0.8),
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    _MatrixButton(
                      text: 'RETURN TO HOME',
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          _createRoute(const WelcomeScreen()),
                          (route) => false,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF00FF41), width: 2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00FF41).withOpacity(0.3),
            blurRadius: 20,
            spreadRadius: 3,
          ),
        ],
      ),
      child: const Text(
        'USER PROFILE',
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Color(0xFF00FF41),
          letterSpacing: 4,
        ),
      ),
    );
  }

  Widget _buildDataCard() {
    String ageCategory = _getAgeCategory(widget.age);
    
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF001a00).withOpacity(0.5),
        border: Border.all(
          color: const Color(0xFF00FF41).withOpacity(0.5),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00FF41).withOpacity(0.2),
            blurRadius: 15,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDataRow('NAME', widget.name),
          const SizedBox(height: 20),
          _buildDivider(),
          const SizedBox(height: 20),
          _buildDataRow('AGE', '${widget.age} ($ageCategory)'),
          const SizedBox(height: 20),
          _buildDivider(),
          const SizedBox(height: 20),
          _buildDataRow('EMAIL', widget.email),
        ],
      ),
    );
  }

  String _getAgeCategory(String ageStr) {
    final age = int.tryParse(ageStr) ?? 0;
    if (age >= 0 && age <= 2) return 'Young';
    if (age >= 3 && age <= 12) return 'Kid';
    if (age >= 13 && age <= 19) return 'Teen';
    if (age >= 20 && age <= 29) return 'Young Adult';
    if (age >= 30 && age <= 49) return 'Adult';
    if (age >= 50 && age <= 64) return 'Unc';
    if (age >= 65 && age <= 100) return 'Grandpa';
    return 'Immortal';
  }

  Widget _buildDataRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '> $label',
          style: TextStyle(
            fontSize: 12,
            color: const Color(0xFF39FF14).withOpacity(0.6),
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            color: Color(0xFF00FF41),
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            const Color(0xFF00FF41).withOpacity(0.5),
            Colors.transparent,
          ],
        ),
      ),
    );
  }
}

// Custom Button Widget
class _MatrixButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;

  const _MatrixButton({
    required this.text,
    required this.onPressed,
  });

  @override
  State<_MatrixButton> createState() => _MatrixButtonState();
}

class _MatrixButtonState extends State<_MatrixButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onPressed();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
        decoration: BoxDecoration(
          color: _isPressed
              ? const Color(0xFF00FF41).withOpacity(0.2)
              : const Color(0xFF001a00),
          border: Border.all(
            color: const Color(0xFF00FF41),
            width: 2,
          ),
          boxShadow: _isPressed
              ? []
              : [
                  BoxShadow(
                    color: const Color(0xFF00FF41).withOpacity(0.5),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ],
        ),
        child: Text(
          widget.text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: _isPressed
                ? const Color(0xFF39FF14)
                : const Color(0xFF00FF41),
            letterSpacing: 3,
          ),
        ),
      ),
    );
  }
}

// Custom Page Route with Fade Transition
Route _createRoute(Widget page) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = 0.0;
      const end = 1.0;
      const curve = Curves.easeInOut;

      var tween = Tween(begin: begin, end: end).chain(
        CurveTween(curve: curve),
      );

      return FadeTransition(
        opacity: animation.drive(tween),
        child: child,
      );
    },
    transitionDuration: const Duration(milliseconds: 500),
  );
}