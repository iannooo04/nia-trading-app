import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../theme/app_theme.dart';

class ApiSetupCard extends StatefulWidget {
  final Function(Map<String, dynamic>)? onSave;

  const ApiSetupCard({super.key, this.onSave});

  @override
  State<ApiSetupCard> createState() => _ApiSetupCardState();
}

class _ApiSetupCardState extends State<ApiSetupCard> {
  String? selectedExchange;
  bool _isApiKeyHidden = true;
  bool _isApiSecretHidden = true;
  
  final TextEditingController _uidController = TextEditingController();
  final TextEditingController _apiKeyController = TextEditingController();
  final TextEditingController _apiSecretController = TextEditingController();

  @override
  void dispose() {
    _uidController.dispose();
    _apiKeyController.dispose();
    _apiSecretController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outline.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                Icon(Icons.key, color: theme.colorScheme.primary, size: 20),
                const SizedBox(width: 12),
                Text('api.bot_status_and_credentials'.tr(), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Divider(height: 1, color: theme.colorScheme.outline.withOpacity(0.1)),
          
          // Form Body
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Exchange Dropdown
                Text('api.exchange'.tr(), style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                const SizedBox(height: 8),
                LayoutBuilder(
                  builder: (context, constraints) {
                    return PopupMenuButton<String?>(
                      initialValue: selectedExchange,
                      color: AppTheme.surfaceContainerHigh,
                      offset: const Offset(0, 56), // Opens exactly below the container
                      constraints: BoxConstraints(
                        minWidth: constraints.maxWidth,
                        maxWidth: constraints.maxWidth,
                      ),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      onSelected: (String? newValue) {
                        setState(() {
                          selectedExchange = newValue;
                        });
                      },
                      itemBuilder: (BuildContext context) {
                        return [
                          PopupMenuItem<String?>(
                            value: null,
                            child: Text('api.exchange_select'.tr(), style: TextStyle(color: theme.colorScheme.onSurfaceVariant)),
                          ),
                          ...['Binance', 'Gate.io', 'KuCoin', 'Realbit', 'WallST', 'WebSea'].map((String value) {
                            return PopupMenuItem<String?>(
                              value: value,
                              child: Text(value),
                            );
                          }),
                        ];
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        decoration: BoxDecoration(
                          color: AppTheme.surfaceContainer,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: theme.colorScheme.outline.withOpacity(0.2)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              selectedExchange ?? 'api.exchange_select'.tr(),
                              style: TextStyle(
                                color: selectedExchange == null ? theme.colorScheme.onSurfaceVariant : theme.colorScheme.onSurface,
                              ),
                            ),
                            Icon(Icons.arrow_drop_down, color: theme.colorScheme.onSurfaceVariant),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),
                
                // UID Input
                Text('api.exchange_uid'.tr(), style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                const SizedBox(height: 8),
                _buildInputField(theme, 'jkstt@naver.com', controller: _uidController),
                const SizedBox(height: 24),

                // API Key Input
                Text('api.api_key'.tr(), style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                const SizedBox(height: 8),
                _buildInputField(
                  theme,
                  '.................',
                  controller: _apiKeyController,
                  isPassword: true,
                  isHidden: _isApiKeyHidden,
                  onToggleVisibility: () => setState(() => _isApiKeyHidden = !_isApiKeyHidden),
                ),
                const SizedBox(height: 24),

                // API Secret Input
                Text('api.api_secret'.tr(), style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                const SizedBox(height: 8),
                _buildInputField(
                  theme,
                  'api.api_secret_placeholder'.tr(),
                  controller: _apiSecretController,
                  isPassword: true,
                  isHidden: _isApiSecretHidden,
                  onToggleVisibility: () => setState(() => _isApiSecretHidden = !_isApiSecretHidden),
                ),
                const SizedBox(height: 32),
                
                // Save Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (selectedExchange == null || _uidController.text.isEmpty || _apiKeyController.text.isEmpty || _apiSecretController.text.isEmpty) {
                        return; // Ensure all fields are filled
                      }
                      
                      final String nowStrFull = DateFormat('yyyy. M. d. a h:mm:ss', 'ko').format(DateTime.now());
                      final String nowStrShort = DateFormat('yyyy. M. d.', 'ko').format(DateTime.now());
                      
                      final data = {
                        'date': nowStrFull,
                        'exchange': selectedExchange,
                        'exchangeBadge': selectedExchange!.toUpperCase(),
                        'uid': _uidController.text,
                        'createdDate': nowStrShort,
                      };
                      
                      widget.onSave?.call(data);
                      
                      setState(() {
                        selectedExchange = null;
                        _uidController.clear();
                        _apiKeyController.clear();
                        _apiSecretController.clear();
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.colorScheme.primary,
                      foregroundColor: theme.colorScheme.onPrimary,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.check, size: 18),
                        const SizedBox(width: 8),
                        Text('api.save'.tr(), style: const TextStyle(fontWeight: FontWeight.bold)),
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

  Widget _buildInputField(ThemeData theme, String hint, {TextEditingController? controller, bool isPassword = false, bool isHidden = false, VoidCallback? onToggleVisibility}) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainer,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: theme.colorScheme.outline.withOpacity(0.2)),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword && isHidden,
        style: const TextStyle(fontSize: 14),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: theme.colorScheme.onSurfaceVariant.withOpacity(0.5)),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    isHidden ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                    color: theme.colorScheme.onSurfaceVariant,
                    size: 18,
                  ),
                  onPressed: onToggleVisibility,
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                )
              : null,
        ),
      ),
    );
  }
}
