import 'dart:math' as math;
import 'package:flutter/material.dart';

class AttributePainter extends CustomPainter {
  final double progressPercent;
  final double strokeWidth, filledStrokeWidth;
  final bgPaint, strokeBgPaint, strokeFilledPaint;
  
  AttributePainter({
    required this.progressPercent,
    this.strokeWidth = 6.0,
    this.filledStrokeWidth = 4.0,
  }) : bgPaint = Paint()..color = const Color.fromARGB(255, 118, 128, 135).withOpacity(0.25),
       strokeBgPaint = Paint()..color = const Color.fromARGB(255, 255, 237, 255),
       strokeFilledPaint = Paint()
        ..color = const Color.fromARGB(255, 219, 243, 255)
        ..style = PaintingStyle.stroke
        ..strokeWidth = filledStrokeWidth
        ..strokeCap = StrokeCap.round;
  
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    
    canvas.drawCircle(center, radius, bgPaint);
    canvas.drawCircle(center, radius - strokeWidth, strokeBgPaint);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - (strokeWidth / 2)),
      -math.pi / 2, // - 45 degrees to start from top
      (progressPercent / 100) * math.pi * 2,
      false,
      strokeFilledPaint,
    );
  }
  
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class AttributeWidget extends StatelessWidget {
  final double size;
  final double progress;
  final Widget child;
  
  const AttributeWidget({
    super.key,
    required this.progress,
    this.size = 60.0,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: AttributePainter(
        progressPercent: progress,
      ),
      size: Size(size, size),
      child: Container(
        padding: EdgeInsets.all(size / 4),
        width: size,
        height: size,
        child: child,
      ),
    );
  }
}