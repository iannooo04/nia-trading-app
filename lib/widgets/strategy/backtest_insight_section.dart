import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../theme/app_theme.dart';

class BacktestInsightSection extends StatelessWidget {
  const BacktestInsightSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 20, offset: Offset(0, 10)),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: theme.colorScheme.outline.withOpacity(0.1))),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('strategy.backtest_insight'.tr(), style: theme.textTheme.titleLarge?.copyWith(fontSize: 18, fontWeight: FontWeight.bold)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text('strategy.past_30_days'.tr(), style: theme.textTheme.labelSmall?.copyWith(fontSize: 10)),
                ),
              ],
            ),
          ),
          
          // Body
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                // ROI Display
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('strategy.projected_roi'.tr(), style: theme.textTheme.labelSmall?.copyWith(fontSize: 10)),
                        const SizedBox(height: 4),
                        Text('+24.8%', style: theme.textTheme.headlineMedium?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w800)),
                      ],
                    ),
                    const SizedBox(width: 24),
                    Container(width: 1, height: 48, color: theme.colorScheme.outline.withOpacity(0.2)),
                    const SizedBox(width: 24),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('strategy.win_rate'.tr(), style: theme.textTheme.labelSmall?.copyWith(fontSize: 10)),
                        const SizedBox(height: 4),
                        Text('68.2%', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                
                // Chart Area (Mock)
                SizedBox(
                  height: 192,
                  width: double.infinity,
                  child: _MockChart(),
                ),
                const SizedBox(height: 32),
                
                // Key Metrics
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.surfaceContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('strategy.max_drawdown'.tr(), style: theme.textTheme.labelSmall?.copyWith(fontSize: 10)),
                            const SizedBox(height: 4),
                            Text('-4.2%', style: theme.textTheme.titleLarge?.copyWith(color: theme.colorScheme.error, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.surfaceContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('strategy.profit_factor'.tr(), style: theme.textTheme.labelSmall?.copyWith(fontSize: 10)),
                            const SizedBox(height: 4),
                            Text('2.14', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MockChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final heights = [0.2, 0.35, 0.25, 0.45, 0.4, 0.6, 0.55, 0.8, 0.7, 0.95];
    
    return Stack(
      children: [
        // Bar Chart
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: heights.map((h) {
            return Container(
              width: 12,
              height: 192 * h,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withOpacity(h > 0.7 ? (h > 0.9 ? 1.0 : 0.2) : 0.1),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(2)),
              ),
            );
          }).toList(),
        ),
        // Line chart overlay approximation
        Positioned.fill(
          child: CustomPaint(
            painter: _LineChartPainter(color: theme.colorScheme.primary),
          ),
        ),
      ],
    );
  }
}

class _LineChartPainter extends CustomPainter {
  final Color color;
  _LineChartPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
      
    final path = Path();
    path.moveTo(0, size.height * 0.9);
    path.quadraticBezierTo(size.width * 0.1, size.height * 0.85, size.width * 0.2, size.height * 0.7);
    path.quadraticBezierTo(size.width * 0.4, size.height * 0.65, size.width * 0.6, size.height * 0.4);
    path.quadraticBezierTo(size.width * 0.8, size.height * 0.35, size.width, size.height * 0.05);
    
    canvas.drawPath(path, paint);
    
    // Gradient fill below path
    final fillPath = Path.from(path);
    fillPath.lineTo(size.width, size.height);
    fillPath.lineTo(0, size.height);
    fillPath.close();
    
    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [color.withOpacity(0.1), color.withOpacity(0.0)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;
      
    canvas.drawPath(fillPath, fillPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
