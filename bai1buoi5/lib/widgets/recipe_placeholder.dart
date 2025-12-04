import 'package:flutter/material.dart';

class RecipePlaceholder extends StatelessWidget {
  final String recipeName;
  final Color backgroundColor;
  final Color foregroundColor;

  const RecipePlaceholder({
    super.key,
    required this.recipeName,
    this.backgroundColor = const Color(0xFFF5DEB3),
    this.foregroundColor = const Color(0xFFD2691E),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      child: CustomPaint(
        painter: RecipePainter(
          recipeName: recipeName,
          foregroundColor: foregroundColor,
        ),
        child: Container(),
      ),
    );
  }
}

class RecipePainter extends CustomPainter {
  final String recipeName;
  final Color foregroundColor;

  RecipePainter({
    required this.recipeName,
    required this.foregroundColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = foregroundColor
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final fillPaint = Paint()
      ..color = foregroundColor.withOpacity(0.3)
      ..style = PaintingStyle.fill;

    final center = Offset(size.width / 2, size.height / 2 - 40);

    switch (recipeName.toLowerCase()) {
      case 'phở bò hà nội':
        _drawPho(canvas, center, size, paint, fillPaint);
        break;
      case 'bánh mì thịt nướng':
        _drawBanhMi(canvas, center, size, paint, fillPaint);
        break;
      case 'gỏi cuốn tôm thịt':
        _drawGoiCuon(canvas, center, size, paint, fillPaint);
        break;
      case 'cơm tấm sườn nướng':
        _drawComTam(canvas, center, size, paint, fillPaint);
        break;
      case 'bún chả hà nội':
        _drawBunCha(canvas, center, size, paint, fillPaint);
        break;
      case 'chả cá hà nội':
        _drawChaCa(canvas, center, size, paint, fillPaint);
        break;
      case 'canh chua cá':
        _drawCanhChua(canvas, center, size, paint, fillPaint);
        break;
      case 'mì xào hoa quỳ':
        _drawMiXao(canvas, center, size, paint, fillPaint);
        break;
      case 'cơm chiên dương châu':
        _drawComChien(canvas, center, size, paint, fillPaint);
        break;
      case 'nem rán':
        _drawNemRan(canvas, center, size, paint, fillPaint);
        break;
      default:
        _drawDefault(canvas, center, size, paint, fillPaint);
    }

    // Draw text
    _drawRecipeName(canvas, size, recipeName);
  }

  void _drawPho(Canvas canvas, Offset center, Size size, Paint paint, Paint fillPaint) {
    canvas.drawOval(
      Rect.fromCenter(center: center, width: 120, height: 60),
      fillPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: center, width: 120, height: 60),
      paint,
    );
    // Noodles
    canvas.drawLine(center + Offset(-30, 10), center + Offset(-20, 30), paint);
    canvas.drawLine(center + Offset(0, 5), center + Offset(10, 35), paint);
    canvas.drawLine(center + Offset(30, 15), center + Offset(35, 40), paint);
  }

  void _drawBanhMi(Canvas canvas, Offset center, Size size, Paint paint, Paint fillPaint) {
    canvas.drawOval(
      Rect.fromCenter(center: center, width: 100, height: 80),
      fillPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: center, width: 100, height: 80),
      paint,
    );
    // Filling inside
    canvas.drawCircle(center + Offset(-20, 0), 8, paint);
    canvas.drawCircle(center + Offset(0, 0), 8, paint);
    canvas.drawCircle(center + Offset(20, 0), 8, paint);
  }

  void _drawGoiCuon(Canvas canvas, Offset center, Size size, Paint paint, Paint fillPaint) {
    // 3 spring rolls at different angles
    for (int i = 0; i < 3; i++) {
      final angle = -20 + (i * 20);
      final offset = center + Offset(i * 40 - 40, 0);
      canvas.save();
      canvas.translate(offset.dx, offset.dy);
      canvas.rotate(angle * 3.14159 / 180);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset.zero, width: 50, height: 70),
          const Radius.circular(8),
        ),
        fillPaint,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset.zero, width: 50, height: 70),
          const Radius.circular(8),
        ),
        paint,
      );
      canvas.restore();
    }
  }

  void _drawComTam(Canvas canvas, Offset center, Size size, Paint paint, Paint fillPaint) {
    // Plate
    canvas.drawOval(
      Rect.fromCenter(center: center, width: 120, height: 80),
      fillPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: center, width: 120, height: 80),
      paint,
    );
    // Rice mound
    canvas.drawOval(
      Rect.fromCenter(center: center + Offset(-20, 0), width: 70, height: 50),
      paint,
    );
    // Meat
    canvas.drawRect(
      Rect.fromCenter(center: center + Offset(-10, 20), width: 50, height: 30),
      paint,
    );
    // Egg
    canvas.drawCircle(center + Offset(40, -10), 25, paint);
  }

  void _drawBunCha(Canvas canvas, Offset center, Size size, Paint paint, Paint fillPaint) {
    canvas.drawOval(
      Rect.fromCenter(center: center, width: 120, height: 60),
      fillPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: center, width: 120, height: 60),
      paint,
    );
    // Noodles
    canvas.drawLine(center + Offset(-40, 5), center + Offset(-30, 25), paint);
    canvas.drawLine(center + Offset(0, 0), center + Offset(10, 25), paint);
    canvas.drawLine(center + Offset(35, 10), center + Offset(40, 30), paint);
    // Meat
    canvas.drawRect(Rect.fromCenter(center: center + Offset(0, -15), width: 40, height: 20), paint);
  }

  void _drawChaCa(Canvas canvas, Offset center, Size size, Paint paint, Paint fillPaint) {
    // Fish shape
    canvas.drawOval(
      Rect.fromCenter(center: center, width: 100, height: 50),
      fillPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: center, width: 100, height: 50),
      paint,
    );
    // Char marks
    canvas.drawLine(center + Offset(-30, -10), center + Offset(-20, 10), paint);
    canvas.drawLine(center + Offset(0, -5), center + Offset(10, 15), paint);
    canvas.drawLine(center + Offset(25, 0), center + Offset(35, 15), paint);
  }

  void _drawCanhChua(Canvas canvas, Offset center, Size size, Paint paint, Paint fillPaint) {
    // Bowl
    canvas.drawOval(
      Rect.fromCenter(center: center, width: 120, height: 70),
      fillPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: center, width: 120, height: 70),
      paint,
    );
    // Soup
    canvas.drawOval(
      Rect.fromCenter(center: center, width: 110, height: 50),
      Paint()
        ..color = Colors.red.withOpacity(0.4)
        ..style = PaintingStyle.fill,
    );
  }

  void _drawMiXao(Canvas canvas, Offset center, Size size, Paint paint, Paint fillPaint) {
    // Noodle mound
    canvas.drawCircle(center + Offset(-20, 0), 40, fillPaint);
    canvas.drawCircle(center + Offset(-20, 0), 40, paint);
    canvas.drawCircle(center + Offset(20, 10), 30, fillPaint);
    canvas.drawCircle(center + Offset(20, 10), 30, paint);
    // Egg on side
    canvas.drawCircle(center + Offset(50, -20), 20, paint);
  }

  void _drawComChien(Canvas canvas, Offset center, Size size, Paint paint, Paint fillPaint) {
    // Rice mound
    canvas.drawOval(
      Rect.fromCenter(center: center, width: 100, height: 70),
      fillPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: center, width: 100, height: 70),
      paint,
    );
    // Shrimp
    canvas.drawCircle(center + Offset(-20, -15), 8, paint);
    canvas.drawCircle(center + Offset(0, -18), 8, paint);
    canvas.drawCircle(center + Offset(20, -10), 8, paint);
    // Egg
    canvas.drawCircle(center + Offset(35, 10), 18, paint);
  }

  void _drawNemRan(Canvas canvas, Offset center, Size size, Paint paint, Paint fillPaint) {
    // 4 spring rolls at different angles
    for (int i = 0; i < 4; i++) {
      final angle = -30 + (i * 25);
      final offset = center + Offset(i * 35 - 50, i % 2 == 0 ? 0 : 20);
      canvas.save();
      canvas.translate(offset.dx, offset.dy);
      canvas.rotate(angle * 3.14159 / 180);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset.zero, width: 35, height: 70),
          const Radius.circular(5),
        ),
        fillPaint,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset.zero, width: 35, height: 70),
          const Radius.circular(5),
        ),
        paint,
      );
      canvas.restore();
    }
  }

  void _drawDefault(Canvas canvas, Offset center, Size size, Paint paint, Paint fillPaint) {
    canvas.drawCircle(center, 50, fillPaint);
    canvas.drawCircle(center, 50, paint);
  }

  void _drawRecipeName(Canvas canvas, Size size, String name) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: name,
        style: TextStyle(
          color: foregroundColor,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        (size.width - textPainter.width) / 2,
        size.height - 40,
      ),
    );
  }

  @override
  bool shouldRepaint(RecipePainter oldDelegate) => false;
}
