import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AnimatedBalance extends StatelessWidget {
  final double income;
  final double spent;

  const AnimatedBalance({
    super.key,
    required this.income,
    required this.spent,
  });

  @override
  Widget build(BuildContext context) {
    final balance = income - spent;

    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 600),
      tween: Tween<double>(begin: 0, end: balance),
      builder: (_, value, __) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.blue.shade50,
          ),
          child: Column(
            children: [
              Text("Balance",
                  style: GoogleFonts.montserrat(
                      fontSize: 22, fontWeight: FontWeight.w600)),
              const SizedBox(height: 10),
              Text(
                "${value.toStringAsFixed(0)} ₽",
                style: GoogleFonts.montserrat(
                  fontSize: 36,
                  fontWeight: FontWeight.w700,
                  color: value >= 0 ? Colors.green : Colors.red,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
