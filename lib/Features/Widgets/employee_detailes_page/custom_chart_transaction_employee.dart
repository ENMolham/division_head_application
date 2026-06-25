import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/User/employee_detailes_page/Data/Model/employee_detailes_page_entity.dart';
import 'package:division_head_application/Features/Widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

class CustomChartTransactionEmployee extends StatelessWidget {
  final EmployeeDetailesPageEntity entity;
  const CustomChartTransactionEmployee({super.key, required this.entity});

  static const List<Color> chartGreenShades = [
    ColorConstant.deepGreen,
    ColorConstant.deepGreenDark,
    ColorConstant.deepGreenMedium,
    ColorConstant.deepGreenLight,
    ColorConstant.deepGreenSoft,
  ];

  @override
  Widget build(BuildContext context) {
    final segments = buildSegments(entity);
    final total = entity.totalTransaction;

    return Container(
      margin: EdgeInsets.only(
        top: context.height(18),
        right: context.width(18),
        left: context.width(18),
      ),
      padding: EdgeInsets.symmetric(
        vertical: context.height(18),
        horizontal: context.width(18),
      ),
      decoration: BoxDecoration(
        color: ColorConstant.white,
        border: BoxBorder.fromLTRB(
          right: BorderSide(color: ColorConstant.grey, width: context.width(2)),
          bottom: BorderSide(
            color: ColorConstant.grey,
            width: context.width(2),
          ),
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: "أداء الموظف",
            color: ColorConstant.black,
            size: context.fontSize(18),
            fontWeight: FontWeight.bold,
            paddingBottom: context.height(18),
          ),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(top: context.height(270)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: segments.asMap().entries.map((e) {
                        return LegendRow(
                          label: e.value.label,
                          count: e.value.value,
                          total: total,
                          color:
                              chartGreenShades[e.key % chartGreenShades.length],
                          context: context,
                        );
                      }).toList(),
                    ),
                  ),
                ),
                SizedBox(
                  width: context.width(270),
                  height: context.width(270),
                  child: DonutChart(
                    segments: segments,
                    total: total,
                    context: context,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Segment> buildSegments(EmployeeDetailesPageEntity e) => [
    Segment('قيد المعالجة', e.inProcessTransaction),
    Segment('محوّلة', e.convertedTransaction),
    Segment('محوّلة استثنائياً', e.exceptionallyConvertedTransaction),
    Segment('معلقة', e.suspendedTransaction),
    Segment('مرفوضة', e.rejectedTransaction),
  ];
}

class Segment {
  final String label;
  final int value;
  const Segment(this.label, this.value);
}

class DonutChart extends StatelessWidget {
  final List<Segment> segments;
  final int total;
  final BuildContext context;

  const DonutChart({
    super.key,
    required this.segments,
    required this.total,
    required this.context,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: DonutPainter(
        segments: segments,
        total: total,
        colors: CustomChartTransactionEmployee.chartGreenShades,
        bgColor: ColorConstant.white,
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomText(
              text: "إجمالي المعاملات",
              color: ColorConstant.grey,
              size: context.fontSize(12),
            ),
            CustomText(
              text: total.toString(),
              color: ColorConstant.black,
              size: context.fontSize(22),
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }
}

class DonutPainter extends CustomPainter {
  final List<Segment> segments;
  final int total;
  final List<Color> colors;
  final Color bgColor;

  const DonutPainter({
    required this.segments,
    required this.total,
    required this.colors,
    required this.bgColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = size.width / 2;
    final innerRadius = outerRadius * 0.56;
    const gapAngle = 0.04;
    final paint = Paint()..style = PaintingStyle.fill;
    double startAngle = -math.pi / 2;
    for (int i = 0; i < segments.length; i++) {
      final seg = segments[i];
      if (seg.value <= 0 || total <= 0) continue;
      final sweepAngle = (seg.value / total) * 2 * math.pi - gapAngle;
      if (sweepAngle <= 0) continue;
      paint.color = colors[i % colors.length];
      final path = Path()
        ..moveTo(
          center.dx + outerRadius * math.cos(startAngle + gapAngle / 2),
          center.dy + outerRadius * math.sin(startAngle + gapAngle / 2),
        );
      final outerRect = Rect.fromCircle(center: center, radius: outerRadius);
      path.arcTo(outerRect, startAngle + gapAngle / 2, sweepAngle, false);
      path.lineTo(
        center.dx +
            innerRadius * math.cos(startAngle + gapAngle / 2 + sweepAngle),
        center.dy +
            innerRadius * math.sin(startAngle + gapAngle / 2 + sweepAngle),
      );
      final innerRect = Rect.fromCircle(center: center, radius: innerRadius);
      path.arcTo(
        innerRect,
        startAngle + gapAngle / 2 + sweepAngle,
        -sweepAngle,
        false,
      );

      path.close();
      canvas.drawPath(path, paint);

      startAngle += sweepAngle + gapAngle;
    }
  }

  @override
  bool shouldRepaint(DonutPainter old) =>
      old.total != total || old.segments != segments;
}

class LegendRow extends StatelessWidget {
  final String label;
  final int count;
  final int total;
  final Color color;
  final BuildContext context;

  const LegendRow({
    super.key,
    required this.label,
    required this.count,
    required this.total,
    required this.color,
    required this.context,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: context.height(8)),
      child: Row(
        children: [
          Container(
            width: context.width(24),
            height: context.width(12),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(context.width(50)),
            ),
          ),
          Expanded(
            child: CustomText(
              text: "${count.toString()} $label",
              color: ColorConstant.black,
              size: context.fontSize(12),
              fontWeight: FontWeight.bold,
              paddingRight: context.width(8),
            ),
          ),
        ],
      ),
    );
  }
}
