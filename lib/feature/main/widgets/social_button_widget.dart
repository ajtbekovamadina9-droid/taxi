import 'package:flutter/material.dart';

class SocialButtonWidget extends StatelessWidget {
  final Widget image;    // Бул жерге эми түз эле Image.asset() виджетин беребиз
  final String text;     // Баскычтын тексти
  final VoidCallback onPressed;

  const SocialButtonWidget({
    Key? key,
    required this.image, // Эми ушул жерден image талап кылынат
    required this.text,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      width: double.infinity,
      height: 56,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Color(0xFFF2F2F2)),
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Сенин сүрөтүң ушул жерге коюлат:
            SizedBox(
              width: 24,
              height: 24,
              child: image,
            ),
            const SizedBox(width: 12), // Сүрөт менен тексттин ортосундагы аралык
            Text(
              text,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}