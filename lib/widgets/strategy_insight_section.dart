import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class StrategyInsightSection extends StatelessWidget {
  const StrategyInsightSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        // Strategy Blueprint Card
        Container(
          decoration: BoxDecoration(
            color: AppTheme.surfaceContainer,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: theme.colorScheme.primary.withOpacity(0.1)),
          ),
          padding: const EdgeInsets.all(32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.shield, color: theme.colorScheme.primary),
                  const SizedBox(width: 12),
                  Text('Strategy Blueprint', style: theme.textTheme.titleLarge),
                ],
              ),
              const SizedBox(height: 24),
              
              // Neural Grid Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Neural Grid Alpha', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.bold, fontSize: 14)),
                    const SizedBox(height: 4),
                    Text(
                      'High-frequency arbitrage strategy leveraging multi-node execution for sub-millisecond market capture.',
                      style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant, height: 1.5),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              
              // Stats
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('EST. APY', style: theme.textTheme.labelSmall?.copyWith(fontSize: 10)),
                          const SizedBox(height: 8),
                          Text('24.8%', style: theme.textTheme.displayMedium?.copyWith(fontSize: 32)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('WIN RATE', style: theme.textTheme.labelSmall?.copyWith(fontSize: 10)),
                          const SizedBox(height: 8),
                          Text('88.2%', style: theme.textTheme.displayMedium?.copyWith(fontSize: 32)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              
              // Network Image Wrapper
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  children: [
                    AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Image.network(
                        'https://lh3.googleusercontent.com/aida-public/AB6AXuCqe9SSPmS--8P2KWnazCEWE4EE6699aqWShK6_NHuYfmEYYd8pmwOd_WRGmEinOeY4ZorYGQzqLRyR5ixYBNv3sS0w_yC2PbSpI3cT4KH1StYtsCHm5rUk7SGOh3h1v6_A-XFyYdamVxSXwGwnKvLfWa6rnNuoHu--JSmCKvUMios3mHNRbBYZ6LhnRh441QU1SeCc_ryVBaiypX5hk3mRDDRde3idbyrWLp4iSNfPrH8LZjbm-IOTlsHz5ssD-9481PuJgs9SnTo',
                        fit: BoxFit.cover,
                        color: AppTheme.surface.withOpacity(0.5),
                        colorBlendMode: BlendMode.srcOver,
                      ),
                    ),
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              AppTheme.surfaceContainer.withOpacity(0.9),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 16,
                      left: 16,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('LIVE VISUALIZER', style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.primary, fontSize: 10)),
                          const SizedBox(height: 4),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: const [
                              _Bar(height: 12, opacity: 0.4),
                              _Bar(height: 20, opacity: 1.0),
                              _Bar(height: 8, opacity: 0.6),
                              _Bar(height: 16, opacity: 0.8),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        
        // Compliance Status
        Container(
          decoration: BoxDecoration(
            color: AppTheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('COMPLIANCE STATUS', style: theme.textTheme.labelSmall?.copyWith(fontSize: 12)),
              const SizedBox(height: 16),
              const _ComplianceRow(
                icon: Icons.check_circle,
                label: '2FA Integration',
                status: 'ACTIVE',
                isActive: true,
              ),
              const SizedBox(height: 8),
              const _ComplianceRow(
                icon: Icons.lock,
                label: 'Hardware Key (U2F)',
                status: 'OFF',
                isActive: false,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Bar extends StatelessWidget {
  final double height;
  final double opacity;
  
  const _Bar({required this.height, required this.opacity});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 4),
      width: 4,
      height: height,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withOpacity(opacity),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}

class _ComplianceRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String status;
  final bool isActive;

  const _ComplianceRow({required this.icon, required this.label, required this.status, required this.isActive});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Opacity(
      opacity: isActive ? 1.0 : 0.5,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppTheme.surfaceContainer,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(icon, size: 16, color: isActive ? theme.colorScheme.primary : theme.colorScheme.onSurface),
                const SizedBox(width: 12),
                Text(label, style: const TextStyle(fontSize: 14)),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: isActive ? theme.colorScheme.primary.withOpacity(0.1) : theme.colorScheme.onSurfaceVariant.withOpacity(0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                status,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: isActive ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
