
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import 'package:grocify/core/theme/app_colors.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // Automatically gets the current device date.
    final today = DateFormat('EEEE, MMM d').format(DateTime.now());

    // Date color changes according to the active theme.
    final dateColor = isDark
        ? AppColors.lime
        : AppColors.accentInk;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20.w,
        16.h,
        20.w,
        16.h,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --------------------------------------------------
          // DATE
          // --------------------------------------------------

          Text(
            today,
            style: theme.textTheme.labelSmall?.copyWith(
              color: dateColor,
              fontSize: 11.sp,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2.sp,
            ),
          ),

          SizedBox(height: 5.h),

          // --------------------------------------------------
          // DASHBOARD TITLE
          // --------------------------------------------------

          Text(
            'Shopping dashboard',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontSize: 29.sp,
              fontWeight: FontWeight.w700,
              letterSpacing: -1.2.sp,
              color: theme.colorScheme.onSurface,
            ),
          ),

          SizedBox(height: 13.h),

          // --------------------------------------------------
          // PROMOTIONAL BANNER
          // --------------------------------------------------

          const _FreshPlanBanner(),
        ],
      ),
    );
  }
}

// ============================================================
// FRESH PLAN BANNER
// ============================================================

class _FreshPlanBanner extends StatelessWidget {
  const _FreshPlanBanner();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // Grocify theme colors.
    const bannerColor = AppColors.lime;
    const textColor = AppColors.onLime;

    final borderColor = isDark
        ? AppColors.darkOutline
        : AppColors.outline;

    return Container(
      width: double.infinity,
      height: 138.h,

      decoration: BoxDecoration(
        color: bannerColor,
        borderRadius: BorderRadius.circular(19.r),

        border: Border.all(
          color: borderColor,
          width: 1.5.w,
        ),

        // Hard Neo-Brutalist shadow.
        boxShadow: [
          BoxShadow(
            color: borderColor,
            offset: Offset(3.w, 4.h),
            blurRadius: 0,
          ),
        ],
      ),

      clipBehavior: Clip.antiAlias,

      child: Stack(
        children: [
          // Pixel-grid background.
          Positioned.fill(
            child: CustomPaint(
              painter: _BannerBackgroundPainter(),
            ),
          ),

          Padding(
            padding: EdgeInsets.fromLTRB(
              12.w,
              10.h,
              8.w,
              8.h,
            ),

            child: Row(
              children: [
                // LEFT SIDE: Banner text.
                Expanded(
                  flex: 6,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      // --------------------------------------
                      // FRESH PLAN BADGE
                      // --------------------------------------

                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 7.w,
                          vertical: 3.h,
                        ),

                        decoration: BoxDecoration(
                          color: AppColors.paper,
                          borderRadius: BorderRadius.circular(5.r),

                          border: Border.all(
                            color: AppColors.outline,
                            width: 1.w,
                          ),
                        ),

                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.auto_awesome,
                              size: 10.sp,
                              color: AppColors.ink,
                            ),

                            SizedBox(width: 4.w),

                            Text(
                              'THE FRESH PLAN',
                              style: theme.textTheme.labelSmall?.copyWith(
                                fontSize: 8.sp,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.7.sp,
                                color: AppColors.ink,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // --------------------------------------
                      // MAIN BANNER HEADING
                      // --------------------------------------

                      Text(
                        'Shop smarter.\nWaste less.',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontSize: 28.sp,
                          height: 1.0,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -1.1.sp,
                          color: textColor,
                        ),
                      ),

                      // --------------------------------------
                      // BANNER SUBTITLE
                      // --------------------------------------

                      Text(
                        'Know your total before checkout.',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,

                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w600,
                          color: textColor,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(width: 2.w),

                // RIGHT SIDE: Grocery illustration.
                Expanded(
                  flex: 4,

                  child: CustomPaint(
                    size: Size(
                      double.infinity,
                      118.h,
                    ),
                    painter: _GroceryIllustrationPainter(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// PIXEL GRID BACKGROUND
// ============================================================

class _BannerBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = AppColors.accentInk.withAlpha(38)
      ..strokeWidth = 0.7
      ..style = PaintingStyle.stroke;

    const gridSpacing = 18.0;

    // Vertical pixel-grid lines.
    for (double x = 0; x <= size.width; x += gridSpacing) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        gridPaint,
      );
    }

    // Horizontal pixel-grid lines.
    for (double y = 0; y <= size.height; y += gridSpacing) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        gridPaint,
      );
    }
  }

  @override
  bool shouldRepaint(
    covariant _BannerBackgroundPainter oldDelegate,
  ) {
    return false;
  }
}

// ============================================================
// GROCERY ILLUSTRATION
// ============================================================

class _GroceryIllustrationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();

    canvas.scale(
      size.width / 150,
      size.height / 110,
    );

    // Illustration outline.
    final outline = Paint()
      ..color = AppColors.onLime
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    // Leaf colors.
    final green = Paint()
      ..color = const Color(0xFF4E8B42)
      ..style = PaintingStyle.fill;

    final lightGreen = Paint()
      ..color = AppColors.fresh
      ..style = PaintingStyle.fill;

    // Carrot color.
    final orange = Paint()
      ..color = const Color(0xFFE99A45)
      ..style = PaintingStyle.fill;

    // Grocery bag color.
    final bagColor = Paint()
      ..color = const Color(0xFFD99B59)
      ..style = PaintingStyle.fill;

    // --------------------------------------------------------
    // GROUND SHADOW
    // --------------------------------------------------------

    canvas.drawOval(
      Rect.fromLTWH(35, 94, 100, 9),
      Paint()
        ..color = AppColors.accentInk.withAlpha(75),
    );

    // --------------------------------------------------------
    // FIRST LEAF
    // --------------------------------------------------------

    final leafOne = Path()
      ..moveTo(58, 45)
      ..cubicTo(42, 30, 48, 12, 57, 9)
      ..cubicTo(70, 21, 69, 35, 58, 45)
      ..close();

    canvas.drawPath(leafOne, green);
    canvas.drawPath(leafOne, outline);

    canvas.drawLine(
      const Offset(58, 43),
      const Offset(57, 17),
      outline,
    );

    // --------------------------------------------------------
    // SECOND LEAF
    // --------------------------------------------------------

    final leafTwo = Path()
      ..moveTo(64, 43)
      ..cubicTo(70, 21, 88, 22, 91, 29)
      ..cubicTo(88, 42, 76, 49, 64, 43)
      ..close();

    canvas.drawPath(leafTwo, lightGreen);
    canvas.drawPath(leafTwo, outline);

    // --------------------------------------------------------
    // CARROT
    // --------------------------------------------------------

    canvas.save();

    canvas.translate(104, 34);
    canvas.rotate(0.28);

    final carrot = Path()
      ..moveTo(-9, -8)
      ..quadraticBezierTo(0, -17, 10, -8)
      ..lineTo(4, 29)
      ..quadraticBezierTo(0, 36, -4, 29)
      ..close();

    canvas.drawPath(carrot, orange);
    canvas.drawPath(carrot, outline);

    canvas.drawLine(
      const Offset(-3, 0),
      const Offset(-1, 5),
      outline,
    );

    canvas.drawLine(
      const Offset(4, 8),
      const Offset(2, 13),
      outline,
    );

    canvas.restore();

    // --------------------------------------------------------
    // GROCERY BAG FRONT
    // --------------------------------------------------------

    final bag = Path()
      ..moveTo(43, 44)
      ..lineTo(105, 44)
      ..lineTo(99, 91)
      ..lineTo(49, 91)
      ..close();

    canvas.drawPath(bag, bagColor);
    canvas.drawPath(bag, outline);

    // --------------------------------------------------------
    // GROCERY BAG SIDE
    // --------------------------------------------------------

    final side = Path()
      ..moveTo(105, 44)
      ..lineTo(116, 38)
      ..lineTo(110, 86)
      ..lineTo(99, 91)
      ..close();

    canvas.drawPath(
      side,
      Paint()
        ..color = const Color(0xFFB87C42),
    );

    canvas.drawPath(side, outline);

    // Top edge of the bag.
    canvas.drawLine(
      const Offset(43, 44),
      const Offset(105, 44),
      outline,
    );

    // --------------------------------------------------------
    // LEAF EMBLEM ON BAG
    // --------------------------------------------------------

    final emblem = Path()
      ..moveTo(65, 72)
      ..cubicTo(69, 59, 84, 59, 87, 62)
      ..cubicTo(84, 76, 73, 80, 65, 72)
      ..close();

    canvas.drawPath(emblem, lightGreen);
    canvas.drawPath(emblem, outline);

    canvas.drawLine(
      const Offset(67, 74),
      const Offset(81, 63),
      outline,
    );

    // --------------------------------------------------------
    // DECORATIVE SPARKLES
    // --------------------------------------------------------

    _drawSparkle(
      canvas,
      16,
      29,
      5,
      outline,
    );

    _drawSparkle(
      canvas,
      130,
      17,
      4,
      outline,
    );

    _drawSparkle(
      canvas,
      139,
      58,
      5,
      outline,
    );

    canvas.restore();
  }

  // Draw plus-shaped decorative sparkles.
  void _drawSparkle(
    Canvas canvas,
    double x,
    double y,
    double radius,
    Paint paint,
  ) {
    canvas.drawLine(
      Offset(x - radius, y),
      Offset(x + radius, y),
      paint,
    );

    canvas.drawLine(
      Offset(x, y - radius),
      Offset(x, y + radius),
      paint,
    );
  }

  @override
  bool shouldRepaint(
    covariant _GroceryIllustrationPainter oldDelegate,
  ) {
    return false;
  }
}
