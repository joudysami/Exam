import 'package:flutter/material.dart';

class QuestionOptionCard extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const QuestionOptionCard({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 18,
        ),
        decoration: BoxDecoration(
          color:
              isSelected
                  ? const Color(0xFFDBEAFE)
                  : Colors.white,

          borderRadius: BorderRadius.circular(16),

          border: Border.all(
            color:
                isSelected
                    ? const Color(0xFF1C74E9)
                    : const Color(0xFFE2E8F0),

            width: isSelected ? 2 : 1,
          ),

          boxShadow: [
            if (!isSelected)
              const BoxShadow(
                color: Color(0x0D000000),
                blurRadius: 12,
                offset: Offset(0, 6),
              ),
          ],
        ),

        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,

              decoration: BoxDecoration(
                shape: BoxShape.circle,

                border: Border.all(
                  color:
                      isSelected
                          ? const Color(0xFF1C74E9)
                          : const Color(0xFFCBD5E1),

                  width: 2,
                ),

                color:
                    isSelected
                        ? const Color(0xFF1C74E9)
                        : Colors.white,
              ),

              child:
                  isSelected
                      ? const Icon(
                        Icons.check,
                        size: 16,
                        color: Colors.white,
                      )
                      : null,
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,

                  color:
                      isSelected
                          ? const Color(0xFF111827)
                          : const Color(0xFF334155),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}