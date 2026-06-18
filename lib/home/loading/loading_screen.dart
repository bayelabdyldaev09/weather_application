import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ShimmerEffect extends StatefulWidget {
  final Widget child;
  final Duration duration;

  const ShimmerEffect({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 1700),
  });

  @override
  State<ShimmerEffect> createState() => _ShimmerEffectState();
}

class _ShimmerEffectState extends State<ShimmerEffect>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _positionAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.duration,
      vsync: this,
    )..repeat();

    _positionAnimation = Tween<double>(begin: -2.0, end: 3.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.linear),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _positionAnimation,
      builder: (context, child) {
        return ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment(_positionAnimation.value, 0),
              end: Alignment(_positionAnimation.value + 1, 0),
              colors: [Color(0xFFC4C4C4), Color(0xFFFFFFFF), Color(0xFFC4C4C4)],
              stops: [0.0, 0.5, 1.0],
            ).createShader(bounds);
          },
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ShimmerEffect(
                    child: Container(
                      width: 20,
                      height: 10,
                      color: Color(0xFFC4C4C4),
                    ),
                  ),
                  ShimmerEffect(
                    child: Container(
                      width: 190,
                      height: 20,
                      margin: EdgeInsets.only(top: 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        color: Color(0xFFC4C4C4),
                      ),
                    ),
                  ),
                  ShimmerEffect(
                    child: Container(
                      width: 20,
                      height: 10,
                      margin: EdgeInsets.only(left: 4),
                      color: Color(0xFFC4C4C4),
                    ),
                  ),
                ],
              ),
              Spacer(),
              Center(
                child: ShimmerEffect(
                  child: Text(
                    '0°C',
                    style: GoogleFonts.poppins(
                      fontSize: 70,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFC4C4C4),
                    ),
                  ),
                ),
              ),
              Spacer(),
              ShimmerEffect(
                child: Container(
                  width: double.infinity,
                  height: 59,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Color(0xFFC4C4C4),
                  ),
                ),
              ),
              const SizedBox(height: 11),
              ShimmerEffect(
                child: Container(
                  width: double.infinity,
                  height: 240,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Color(0xFFC4C4C4),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
