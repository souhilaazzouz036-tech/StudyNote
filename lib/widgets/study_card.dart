import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StudyCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String iconName;
  final VoidCallback onTap;
  final bool highlighted;

  const StudyCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.iconName,
    required this.onTap,
    this.highlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: highlighted
          ? const Color(0xFF7050D2)
          : Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          height: 72,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: highlighted
                      ? const Color(0xFF8468DB)
                      : const Color(0xFFF6F3FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    'assets/icons/$iconName.svg',
                    width: 26,
                    height: 26,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: highlighted
                            ? Colors.white
                            : const Color(0xFF19162C),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: highlighted
                            ? Colors.white
                            : const Color(0xFF827D95),
                      ),
                    ),
                  ],
                ),
              ),
              SvgPicture.asset(
                highlighted
                    ? 'assets/icons/arrow_white.svg'
                    : 'assets/icons/arrow.svg',
                width: 16,
                height: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}