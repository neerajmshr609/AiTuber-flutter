import 'package:draw_on_path/draw_on_path.dart';
import 'package:draw_on_path/utils.dart';
import 'package:flutter/material.dart';

class MyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0xFFedc71e),
          Color(0xFFd79823),
        ],
      ).createShader(Rect.fromPoints(
        Offset(0, size.height / 2),
        Offset(size.width * 1.31, size.height / 2),
      ));
    Path path = Path();

    // Path number 1

    path = Path();
    path.moveTo(size.width * 1.1, size.height * 0.97);
    path.cubicTo(size.width * 0.81, size.height * 0.6, size.width / 2,
        size.height * 0.6, size.width / 5, size.height * 0.97);
    path.cubicTo(size.width * 0.19, size.height * 0.76, size.width * 0.17,
        size.height * 0.55, size.width * 0.16, size.height * 0.34);
    path.cubicTo(size.width * 0.48, -0.07, size.width * 0.83, -0.07,
        size.width * 1.16, size.height * 0.34);
    path.cubicTo(size.width * 1.14, size.height * 0.55, size.width * 1.12,
        size.height * 0.76, size.width * 1.1, size.height * 0.97);
    path.cubicTo(size.width * 1.1, size.height * 0.97, size.width * 1.1,
        size.height * 0.97, size.width * 1.1, size.height * 0.97);
    canvas.drawPath(path, paint);

    path = Path();
    path.lineTo(size.width * 0.26, size.height * 0.18);
    path.cubicTo(size.width * 0.26, size.height * 0.18, size.width * 0.26, 0,
        size.width * 0.26, 0);
    path.cubicTo(size.width * 0.26, 0, size.width * 0.18, size.height * 0.26,
        size.width * 0.18, size.height * 0.26);
    path.cubicTo(size.width / 5, size.height * 0.23, size.width * 0.23,
        size.height / 5, size.width * 0.26, size.height * 0.18);
    path.cubicTo(size.width * 0.26, size.height * 0.18, size.width * 0.26,
        size.height * 0.18, size.width * 0.26, size.height * 0.18);
    canvas.drawPath(path, paint);

    // Path number 3

    path = Path();
    path.lineTo(size.width * 0.24, size.height * 0.01);
    path.cubicTo(size.width * 0.19, size.height * 0.04, size.width * 0.08,
        size.height * 0.13, 0, size.height * 0.36);
    path.cubicTo(0, size.height * 0.36, size.width * 0.08, size.height * 0.59,
        size.width * 0.08, size.height * 0.59);
    path.cubicTo(size.width * 0.08, size.height * 0.59, size.width * 0.04,
        size.height, size.width * 0.04, size.height);
    path.cubicTo(size.width * 0.1, size.height * 0.92, size.width * 0.15,
        size.height * 0.86, size.width * 0.18, size.height * 0.82);
    path.cubicTo(size.width * 0.18, size.height * 0.82, size.width * 0.14,
        size.height / 3, size.width * 0.14, size.height / 3);
    path.cubicTo(size.width * 0.14, size.height / 3, size.width * 0.24,
        size.height * 0.01, size.width * 0.24, size.height * 0.01);
    canvas.drawPath(path, paint);

    // Path number 4

    path = Path();
    path.lineTo(size.width * 1.06, size.height * 0.18);
    path.cubicTo(size.width * 1.06, size.height * 0.18, size.width * 1.06, 0,
        size.width * 1.06, 0);
    path.cubicTo(size.width * 1.06, 0, size.width * 1.13, size.height * 0.26,
        size.width * 1.13, size.height * 0.26);
    path.cubicTo(size.width * 1.11, size.height * 0.23, size.width * 1.08,
        size.height / 5, size.width * 1.06, size.height * 0.18);
    path.cubicTo(size.width * 1.06, size.height * 0.18, size.width * 1.06,
        size.height * 0.18, size.width * 1.06, size.height * 0.18);
    canvas.drawPath(path, paint);

    // Path number 5

    path = Path();
    path.lineTo(size.width * 1.08, size.height * 0.01);
    path.cubicTo(size.width * 1.13, size.height * 0.04, size.width * 1.24,
        size.height * 0.13, size.width * 1.31, size.height * 0.36);
    path.cubicTo(size.width * 1.31, size.height * 0.36, size.width * 1.23,
        size.height * 0.59, size.width * 1.23, size.height * 0.59);
    path.cubicTo(size.width * 1.23, size.height * 0.59, size.width * 1.27,
        size.height, size.width * 1.27, size.height);
    path.cubicTo(size.width * 1.22, size.height * 0.92, size.width * 1.17,
        size.height * 0.86, size.width * 1.13, size.height * 0.82);
    path.cubicTo(size.width * 1.13, size.height * 0.82, size.width * 1.17,
        size.height / 3, size.width * 1.17, size.height / 3);
    path.cubicTo(size.width * 1.17, size.height / 3, size.width * 1.08,
        size.height * 0.01, size.width * 1.08, size.height * 0.01);
    canvas.drawPath(path, paint);

    // Path number 6

    path = Path();
    path.lineTo(size.width * 1.08, size.height * 0.01);
    path.cubicTo(size.width * 1.13, size.height * 0.04, size.width * 1.24,
        size.height * 0.13, size.width * 1.31, size.height * 0.36);
    path.cubicTo(size.width * 1.31, size.height * 0.36, size.width * 1.23,
        size.height * 0.59, size.width * 1.23, size.height * 0.59);
    path.cubicTo(size.width * 1.23, size.height * 0.59, size.width * 1.27,
        size.height, size.width * 1.27, size.height);
    path.cubicTo(size.width * 1.22, size.height * 0.92, size.width * 1.17,
        size.height * 0.86, size.width * 1.13, size.height * 0.82);
    path.cubicTo(size.width * 1.13, size.height * 0.82, size.width * 1.17,
        size.height / 3, size.width * 1.17, size.height / 3);
    path.cubicTo(size.width * 1.17, size.height / 3, size.width * 1.08,
        size.height * 0.01, size.width * 1.08, size.height * 0.01);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}

class MyPainterText extends CustomPainter {
  final String text;

  MyPainterText(this.text);
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint();
    Path path = Path();

    path = Path();
    paint.color = Colors.transparent;

    path.moveTo(size.width * 0.18, size.height * 0.65);
    path.cubicTo(size.width * 0.48, size.height * 0.32, size.width * 0.83,
        size.height * 0.32, size.width * 1.13, size.height * 0.65);
    canvas.drawPath(path, paint);
    canvas.drawMyTextOnPath(text, path,
        textStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold), isClosed: true);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}

extension DrawOnPath on Canvas {
  void drawMyTextOnPath(
    String text,
    Path path, {
    TextStyle textStyle = const TextStyle(),
    double letterSpacing = 0.0,
    bool autoSpacing = false,
    bool isClosed = false,
    TextDirection textDirection = TextDirection.ltr,
    TextAlignment textAlignment = TextAlignment.mid,
  }) {
    if (text.isEmpty) {
      return;
    }

    final pathMetrics = path.computeMetrics();
    final pathMetricsList = pathMetrics.toList();

    var totalLength = 0.0;
    var start = 0.0;
    if (autoSpacing && text.length > 1) {
      for (var metric in path.computeMetrics()) {
        totalLength += metric.length;
      }

      final textSize = getTextPainterFor(
        text,
        textStyle,
        textDirection: textDirection,
      ).size;

      final chars = isClosed ? (text.length) : (text.length - 1);

      letterSpacing = (totalLength - textSize.width) / chars;
      start = (totalLength - textSize.width) / 2;
    }
    if (text.length > 1) {
      for (var metric in path.computeMetrics()) {
        totalLength += metric.length;
      }
      final textSize = getTextPainterFor(
        text,
        textStyle,
        textDirection: textDirection,
      ).size;
      start = (totalLength - textSize.width) / 2;
    }
    int currentMetric = 0;

    double currDist = start;
    for (int i = 0; i < text.length; i++) {
      final textPainter = getTextPainterFor(
        text[i],
        textStyle,
        textDirection: textDirection,
      );
      final charSize = textPainter.size;

      final tangent = pathMetricsList[currentMetric]
          .getTangentForOffset(currDist + charSize.width / 2)!;
      final currLetterPos = tangent.position;
      final currLetterAngle = tangent.angle;

      save();
      translate(currLetterPos.dx, currLetterPos.dy);
      rotate(-currLetterAngle);
      textPainter.paint(
        this,
        currLetterPos
            .translate(
              -currLetterPos.dx,
              -currLetterPos.dy,
            )
            .translate(
              -charSize.width * 0.5,
              -charSize.height *
                  getTranslateYFactorForTextAlignment(textAlignment),
            ),
      );
      restore();
      currDist += charSize.width + letterSpacing;

      if (currDist > pathMetricsList[currentMetric].length) {
        currDist = start;
        currentMetric++;
      }

      if (currentMetric == pathMetricsList.length) {
        break;
      }
    }
  }
}
