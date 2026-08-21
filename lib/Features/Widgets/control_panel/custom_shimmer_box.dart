import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:flutter/material.dart';

class CustomShimmerBox extends StatefulWidget {
  final double width;
  final double height;
  final double radius;
  const CustomShimmerBox({
    super.key,
    required this.width,
    required this.height,
    this.radius = 8,
  });

  @override
  State<CustomShimmerBox> createState() => _CustomShimmerBoxState();
}

class _CustomShimmerBoxState extends State<CustomShimmerBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            color: Color.lerp(
              ColorConstant.greyLight,
              // ignore: deprecated_member_use
              ColorConstant.grey.withOpacity(0.35),
              _controller.value,
            ),
            borderRadius: BorderRadius.circular(widget.radius),
          ),
        );
      },
    );
  }
}
