// ignore_for_file: deprecated_member_use

import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/User/control_panel/manager/division_section/Data/Model/division_section_entity.dart';
import 'package:division_head_application/Features/Widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomTrendChart extends StatefulWidget {
  final List<PerformancePoint> weeklyPoints;
  final List<PerformancePoint> monthlyPoints;
  const CustomTrendChart({
    super.key,
    required this.weeklyPoints,
    required this.monthlyPoints,
  });

  @override
  State<CustomTrendChart> createState() => _CustomTrendChartState();
}

class _CustomTrendChartState extends State<CustomTrendChart> {
  bool _isMonthly = false;

  @override
  Widget build(BuildContext context) {
    final points = _isMonthly ? widget.monthlyPoints : widget.weeklyPoints;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CustomText(
              text: "أداء الشعبة (اتجاهات الإنتاج)",
              color: ColorConstant.deepGreen,
              size: context.fontSize(15),
              fontWeight: FontWeight.bold,
            ),
            Spacer(),
            _ToggleChip(
              text: "شهري",
              isSelected: _isMonthly,
              onTap: () => setState(() => _isMonthly = true),
            ),
            SizedBox(width: context.width(10)),
            _ToggleChip(
              text: "أسبوعي",
              isSelected: !_isMonthly,
              onTap: () => setState(() => _isMonthly = false),
            ),
          ],
        ),
        SizedBox(
          height: context.height(340),
          child: Padding(
            padding: EdgeInsets.only(top: context.height(24)),
            child: CustomPaint(
              size: Size(context.screenWidth, context.height(196)),
              painter: _TrendChartPainter(
                values: points.map((e) => e.value.toDouble()).toList(),
                lineColor: ColorConstant.bronze,
                fillColor: ColorConstant.khaki,
              ),
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: points
              .map(
                (e) => CustomText(
                  text: e.label,
                  color: ColorConstant.grey,
                  size: context.fontSize(12),
                  fontWeight: FontWeight.w400,
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class _ToggleChip extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;
  const _ToggleChip({
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(context.width(50)),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.width(18),
          vertical: context.height(6),
        ),
        decoration: BoxDecoration(
          color: isSelected ? ColorConstant.deepGreen : ColorConstant.greyLight,
          borderRadius: BorderRadius.circular(context.width(50)),
        ),
        child: CustomText(
          text: text,
          color: isSelected ? ColorConstant.white : ColorConstant.black,
          size: context.fontSize(11),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _TrendChartPainter extends CustomPainter {
  final List<double> values;
  final Color lineColor;
  final Color fillColor;
  _TrendChartPainter({
    required this.values,
    required this.lineColor,
    required this.fillColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2) return;

    final maxVal = values.reduce((a, b) => a > b ? a : b);
    final minVal = values.reduce((a, b) => a < b ? a : b);
    final range = (maxVal - minVal) == 0 ? 1 : (maxVal - minVal);
    final dx = size.width / (values.length - 1);

    final points = <Offset>[];
    for (int i = 0; i < values.length; i++) {
      final normalized = (values[i] - minVal) / range;
      final y =
          size.height - (normalized * size.height * 0.82) - size.height * 0.06;
      points.add(Offset(dx * i, y));
    }

    final linePath = Path()..moveTo(points.first.dx, points.first.dy);
    for (int i = 0; i < points.length - 1; i++) {
      final p0 = points[i];
      final p1 = points[i + 1];
      final mid = Offset((p0.dx + p1.dx) / 2, (p0.dy + p1.dy) / 2);
      linePath.quadraticBezierTo(p0.dx, p0.dy, mid.dx, mid.dy);
    }
    linePath.lineTo(points.last.dx, points.last.dy);

    final fillPath = Path()
      ..addPath(linePath, Offset.zero)
      ..lineTo(points.last.dx, size.height)
      ..lineTo(points.first.dx, size.height)
      ..close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [fillColor.withOpacity(0.35), fillColor.withOpacity(0.0)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawPath(fillPath, fillPaint);

    final linePaint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(linePath, linePaint);

    final dotPaint = Paint()..color = lineColor;
    canvas.drawCircle(points.last, 4.5, dotPaint);
    canvas.drawCircle(
      points.last,
      7,
      Paint()
        ..color = lineColor.withOpacity(0.25)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant _TrendChartPainter oldDelegate) =>
      oldDelegate.values != values;
}
