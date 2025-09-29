import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class HeatmapScreen extends StatefulWidget {
  const HeatmapScreen({super.key});

  @override
  State<HeatmapScreen> createState() => _HeatmapScreenState();
}

class _HeatmapScreenState extends State<HeatmapScreen> {
  String _selectedField = 'Field A';
  final List<String> _fields = ['Field A', 'Field B', 'Field C'];
  
  // Mock heatmap data
  final List<List<int>> _heatmapData = [
    [3, 3, 2, 2, 1, 1, 1, 1],
    [3, 3, 2, 2, 1, 1, 1, 1],
    [2, 2, 2, 1, 1, 1, 1, 1],
    [2, 1, 1, 1, 1, 1, 1, 1],
    [1, 1, 1, 1, 1, 1, 1, 1],
    [1, 1, 1, 1, 1, 1, 1, 1],
  ];

  Color _getHeatmapColor(int level) {
    switch (level) {
      case 3:
        return Colors.red[700]!; // High risk
      case 2:
        return Colors.orange[600]!; // Medium risk
      case 1:
      default:
        return Colors.green[400]!; // Low risk
    }
  }

  String _getRiskLevel(int level) {
    switch (level) {
      case 3:
        return 'high_risk'.tr();
      case 2:
        return 'medium_risk'.tr();
      case 1:
      default:
        return 'low_risk'.tr();
    }
  }

  Widget _buildHeatmapGrid() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'infection_map'.tr(),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          
          // Heatmap Grid
          AspectRatio(
            aspectRatio: 4 / 3,
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: _heatmapData[0].length,
                crossAxisSpacing: 2,
                mainAxisSpacing: 2,
              ),
              itemCount: _heatmapData.length * _heatmapData[0].length,
              itemBuilder: (context, index) {
                final row = index ~/ _heatmapData[0].length;
                final col = index % _heatmapData[0].length;
                final level = _heatmapData[row][col];
                
                return GestureDetector(
                  onTap: () => _showCellDetails(row, col, level),
                  child: Container(
                    decoration: BoxDecoration(
                      color: _getHeatmapColor(level),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Center(
                      child: Text(
                        level.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showCellDetails(int row, int col, int level) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('sector_details'.tr()),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${'sector'.tr()}: ${String.fromCharCode(65 + row)}${col + 1}'),
            const SizedBox(height: 8),
            Text('${'risk_level'.tr()}: ${_getRiskLevel(level)}'),
            const SizedBox(height: 8),
            Text('${'last_updated'.tr()}: ${DateFormat('MMM dd, HH:mm').format(DateTime.now().subtract(Duration(hours: level)))}'),
            const SizedBox(height: 16),
            if (level > 1)
              Text(
                'spray_recommendation'.tr(),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('close'.tr()),
          ),
          if (level > 1)
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/spray-control');
              },
              child: Text('spray_now'.tr()),
            ),
        ],
      ),
    );
  }

  Widget _buildLegend() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'legend'.tr(),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          
          _buildLegendItem(Colors.red[700]!, 'high_risk'.tr(), '80-100%'),
          _buildLegendItem(Colors.orange[600]!, 'medium_risk'.tr(), '40-79%'),
          _buildLegendItem(Colors.green[400]!, 'low_risk'.tr(), '0-39%'),
        ],
      ),
    );
  }

  Widget _buildLegendItem(Color color, String label, String percentage) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Text(
            percentage,
            style: const TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildFieldSelector() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.map, size: 28),
          const SizedBox(width: 12),
          Text(
            'select_field'.tr(),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const Spacer(),
          DropdownButton<String>(
            value: _selectedField,
            items: _fields.map((field) {
              return DropdownMenuItem(
                value: field,
                child: Text(field),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                _selectedField = value!;
              });
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('infection_heatmap'.tr()),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('map_refreshed'.tr()),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            icon: const Icon(Icons.refresh),
            tooltip: 'refresh'.tr(),
          ),
        ],
      ),
      
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Field Selector
              _buildFieldSelector(),
              
              const SizedBox(height: 16),
              
              // Heatmap
              Expanded(
                flex: 3,
                child: _buildHeatmapGrid(),
              ),
              
              const SizedBox(height: 16),
              
              // Legend
              _buildLegend(),
              
              const SizedBox(height: 16),
              
              // Last Updated
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.update, color: Colors.blue),
                    const SizedBox(width: 8),
                    Text(
                      '${'last_updated'.tr()}: ${DateFormat('MMM dd, yyyy HH:mm').format(DateTime.now().subtract(const Duration(hours: 2)))}',
                      style: const TextStyle(color: Colors.blue),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}