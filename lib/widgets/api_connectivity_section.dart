import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../theme/app_theme.dart';

class ApiConnectivitySection extends StatelessWidget {
  const ApiConnectivitySection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(32),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // Background Gradient Blob
          Positioned(
            right: -60,
            top: -60,
            child: Container(
              width: 128,
              height: 128,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: theme.colorScheme.primary.withOpacity(0.05),
                boxShadow: [
                  BoxShadow(color: theme.colorScheme.primary.withOpacity(0.05), blurRadius: 60, spreadRadius: 30),
                ],
              ),
            ),
          ),
          
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(Icons.api, color: theme.colorScheme.primary),
                  ),
                  const SizedBox(width: 16),
                  Text('api.connectivity'.tr(), style: theme.textTheme.titleLarge),
                ],
              ),
              const SizedBox(height: 32),
              
              // Provider Dropdown Mock
              _Label('api.exchange_provider'.tr()),
              const SizedBox(height: 8),
              _InputContainer(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('api.binance_global'.tr()),
                    Icon(Icons.expand_more, color: theme.colorScheme.outline),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              
              // API Keys
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth > 500) {
                    return Row(
                      children: [
                        Expanded(child: _ApiKeyField('api.api_public_key'.tr(), isPassword: false)),
                        const SizedBox(width: 16),
                        Expanded(child: _ApiKeyField('api.secret_key'.tr(), isPassword: true)),
                      ],
                    );
                  } else {
                    return Column(
                      children: [
                        _ApiKeyField('api.api_public_key'.tr(), isPassword: false),
                        const SizedBox(height: 24),
                        _ApiKeyField('api.secret_key'.tr(), isPassword: true),
                      ],
                    );
                  }
                },
              ),
              const SizedBox(height: 24),
              
              // Footer
              Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Encryption: AES-256-GCM Military Grade',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ApiKeyField extends StatelessWidget {
  final String label;
  final bool isPassword;

  const _ApiKeyField(this.label, {required this.isPassword});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Label(label),
        const SizedBox(height: 8),
        _InputContainer(
          child: Text(
            isPassword ? '••••••••••••••••' : '••••••••••••••••',
            style: const TextStyle(letterSpacing: 2.0),
          ),
        ),
      ],
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 12),
    );
  }
}

class _InputContainer extends StatelessWidget {
  final Widget child;
  const _InputContainer({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(6),
      ),
      child: child,
    );
  }
}
