import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class CandleChartSection extends StatelessWidget {
  const CandleChartSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      height: 450,
      child: Column(
        children: [
          // Header Controls
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  _TimeButton(label: '1H', isActive: true),
                  _TimeButton(label: '4H', isActive: false),
                  _TimeButton(label: '1D', isActive: false),
                  _TimeButton(label: '1W', isActive: false),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.settings, color: theme.colorScheme.onSurfaceVariant),
                  const SizedBox(width: 16),
                  Icon(Icons.fullscreen, color: theme.colorScheme.onSurfaceVariant),
                ],
              )
            ],
          ),
          const SizedBox(height: 24),
          
          // Mock Chart Area
          Expanded(
            child: Stack(
              children: [
                // Grid lines
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(4, (index) => Divider(color: theme.colorScheme.outline.withOpacity(0.1))),
                ),
                
                // Candles Mock
                const Padding(
                  padding: EdgeInsets.only(bottom: 32),
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _Candle(isUp: true, hRatio: 0.3, wickRatio: 0.4),
                        _Candle(isUp: true, hRatio: 0.4, wickRatio: 0.5),
                        _Candle(isUp: false, hRatio: 0.35, wickRatio: 0.55),
                        _Candle(isUp: true, hRatio: 0.45, wickRatio: 0.55),
                        _Candle(isUp: true, hRatio: 0.6, wickRatio: 0.8),
                        _Candle(isUp: false, hRatio: 0.5, wickRatio: 0.6),
                        _Candle(isUp: true, hRatio: 0.3, wickRatio: 0.4),
                        _Candle(isUp: true, hRatio: 0.4, wickRatio: 0.5),
                        _Candle(isUp: false, hRatio: 0.35, wickRatio: 0.55),
                        _Candle(isUp: true, hRatio: 0.45, wickRatio: 0.55),
                        _Candle(isUp: true, hRatio: 0.7, wickRatio: 0.9),
                        _Candle(isUp: true, hRatio: 0.8, wickRatio: 0.95),
                        _Candle(isUp: false, hRatio: 0.6, wickRatio: 0.8),
                        _Candle(isUp: true, hRatio: 0.65, wickRatio: 0.75),
                      ],
                    ),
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

class _TimeButton extends StatelessWidget {
  final String label;
  final bool isActive;

  const _TimeButton({required this.label, required this.isActive});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: isActive ? AppTheme.surfaceContainerHighest : Colors.transparent,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: isActive ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _Candle extends StatelessWidget {
  final bool isUp;
  final double hRatio;
  final double wickRatio;

  const _Candle({required this.isUp, required this.hRatio, required this.wickRatio});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = isUp ? theme.colorScheme.primary : theme.colorScheme.error;
    final alpha = isUp ? 0.4 : 0.4;
    
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2.0),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final maxHeight = 300.0; 
            final bodyHeight = maxHeight * hRatio;
            final wickHeight = maxHeight * wickRatio;
            
            return Stack(
              alignment: Alignment.bottomCenter,
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  bottom: -wickHeight * 0.1, 
                  child: Container(
                    width: 2,
                    height: wickHeight,
                    color: color.withOpacity(0.4),
                  ),
                ),
                Container(
                  height: bodyHeight,
                  decoration: BoxDecoration(
                    color: color.withOpacity(alpha),
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(2)),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
