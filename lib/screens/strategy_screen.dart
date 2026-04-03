import 'package:flutter/material.dart';
import '../../widgets/strategy/strategy_top_bar.dart';
import '../../widgets/strategy/strategy_creation_card.dart';
import '../../widgets/strategy/strategy_list_card.dart';

class StrategyScreen extends StatefulWidget {
  const StrategyScreen({super.key});

  @override
  State<StrategyScreen> createState() => _StrategyScreenState();
}

class _StrategyScreenState extends State<StrategyScreen> {
  Map<String, dynamic>? _editingStrategy;
  final List<Map<String, dynamic>> _strategies = [
    {
      'id': '1',
      'date': '2026. 3. 21. 오후 4:01:33',
      'name': 'test 공격형',
      'typeBadge': 'AI_ATTACK',
      'desc': 'BOX: ~~-, touch:- | TREND: U:-/L:- | len:14, ADX>=35, Vol Index>=0...',
      'type': 0, // Aggressive
      'baseEntry': '10',
      'maxEntry': '100',
      'leverage': '20',
      'allowReverse': false,
      'useMartingale': true,
      'martingaleMult': '2.0',
    }
  ];

  void _handleEditItem(Map<String, dynamic> data) {
    setState(() {
      _editingStrategy = data;
    });
  }

  void _handleCancelEdit() {
    setState(() {
      _editingStrategy = null;
    });
  }

  void _handleSubmit(Map<String, dynamic> data) {
    setState(() {
      if (_editingStrategy != null) {
        final index = _strategies.indexWhere((s) => s['id'] == _editingStrategy!['id']);
        if (index != -1) {
          _strategies[index] = data;
        }
        _editingStrategy = null;
      } else {
        _strategies.insert(0, data);
      }
    });
  }

  void _handleDelete(Set<int> indices) {
    setState(() {
      final sortedIndices = indices.toList()..sort((a, b) => b.compareTo(a));
      for (int index in sortedIndices) {
        if (index >= 0 && index < _strategies.length) {
          _strategies.removeAt(index);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1024;

    return Scaffold(
      backgroundColor: const Color(0xFF0e1514),
      appBar: const StrategyTopBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? 32.0 : 16.0,
            vertical: 48.0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StrategyCreationCard(
                editData: _editingStrategy,
                onCancel: _handleCancelEdit,
                onSubmit: _handleSubmit,
              ),
              const SizedBox(height: 32),
              StrategyListCard(
                strategies: _strategies,
                onEdit: _handleEditItem,
                onDelete: _handleDelete,
              ),
              const SizedBox(height: 120), // Padding for persistent BottomNavBar
            ],
          ),
        ),
      ),
    );
  }
}
