import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class InfectionRecord {
  final DateTime date;
  final String field;
  final String severity;
  final Color severityColor;
  final String description;
  final bool treated;

  InfectionRecord({
    required this.date,
    required this.field,
    required this.severity,
    required this.severityColor,
    required this.description,
    required this.treated,
  });
}

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final List<InfectionRecord> _records = [
    InfectionRecord(
      date: DateTime.now().subtract(const Duration(days: 1)),
      field: 'Field A - Block 2',
      severity: 'moderate_infection',
      severityColor: Colors.orange,
      description: 'Fungal infection detected in tomato plants',
      treated: true,
    ),
    InfectionRecord(
      date: DateTime.now().subtract(const Duration(days: 3)),
      field: 'Field B - Block 1',
      severity: 'severe_infection',
      severityColor: Colors.red,
      description: 'Bacterial blight on pepper plants',
      treated: true,
    ),
    InfectionRecord(
      date: DateTime.now().subtract(const Duration(days: 5)),
      field: 'Field A - Block 1',
      severity: 'mild_infection',
      severityColor: Colors.yellow[700]!,
      description: 'Early signs of aphid infestation',
      treated: true,
    ),
    InfectionRecord(
      date: DateTime.now().subtract(const Duration(days: 7)),
      field: 'Field C - Block 3',
      severity: 'severe_infection',
      severityColor: Colors.red,
      description: 'Late blight in potato crop',
      treated: true,
    ),
    InfectionRecord(
      date: DateTime.now().subtract(const Duration(days: 10)),
      field: 'Field B - Block 2',
      severity: 'mild_infection',
      severityColor: Colors.yellow[700]!,
      description: 'Whitefly population increase',
      treated: true,
    ),
  ];

  String _selectedFilter = 'all';
  final List<String> _filters = ['all', 'severe', 'moderate', 'mild'];

  List<InfectionRecord> get _filteredRecords {
    if (_selectedFilter == 'all') return _records;
    return _records.where((record) => 
      record.severity.contains(_selectedFilter)).toList();
  }

  Widget _buildFilterChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _filters.map((filter) {
          final isSelected = _selectedFilter == filter;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(_getFilterLabel(filter)),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedFilter = filter;
                });
              },
              selectedColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
              backgroundColor: Colors.grey[200],
            ),
          );
        }).toList(),
      ),
    );
  }

  String _getFilterLabel(String filter) {
    switch (filter) {
      case 'all':
        return 'all_infections'.tr();
      case 'severe':
        return 'severe_infections'.tr();
      case 'moderate':
        return 'moderate_infections'.tr();
      case 'mild':
        return 'mild_infections'.tr();
      default:
        return filter;
    }
  }

  Widget _buildInfectionCard(InfectionRecord record) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 4,
      child: InkWell(
        onTap: () => _showRecordDetails(record),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with date and status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    DateFormat('MMM dd, yyyy').format(record.date),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: record.severityColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: record.severityColor),
                    ),
                    child: Text(
                      record.severity.tr(),
                      style: TextStyle(
                        color: record.severityColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Field information
              Row(
                children: [
                  Icon(
                    Icons.location_on,
                    size: 20,
                    color: Colors.grey[600],
                  ),
                  const SizedBox(width: 8),
                  Text(
                    record.field,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 8),
              
              // Description
              Text(
                record.description,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              
              const SizedBox(height: 12),
              
              // Treatment status and time
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        record.treated ? Icons.check_circle : Icons.warning,
                        size: 20,
                        color: record.treated ? Colors.green : Colors.orange,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        record.treated 
                            ? 'treated'.tr() 
                            : 'pending_treatment'.tr(),
                        style: TextStyle(
                          color: record.treated ? Colors.green : Colors.orange,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    DateFormat('HH:mm').format(record.date),
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showRecordDetails(InfectionRecord record) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('infection_details'.tr()),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailRow('date'.tr(), DateFormat('MMM dd, yyyy HH:mm').format(record.date)),
            _buildDetailRow('field'.tr(), record.field),
            _buildDetailRow('severity'.tr(), record.severity.tr()),
            _buildDetailRow('description'.tr(), record.description),
            _buildDetailRow('status'.tr(), 
              record.treated ? 'treated'.tr() : 'pending_treatment'.tr()),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('close'.tr()),
          ),
          if (!record.treated)
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/spray-control');
              },
              child: Text('treat_now'.tr()),
            ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryStats() {
    final totalInfections = _records.length;
    final treatedInfections = _records.where((r) => r.treated).length;
    final severeInfections = _records.where((r) => r.severity.contains('severe')).length;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primary,
            Theme.of(context).colorScheme.primary.withOpacity(0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('total_infections'.tr(), totalInfections.toString()),
          _buildStatItem('treated'.tr(), treatedInfections.toString()),
          _buildStatItem('severe_cases'.tr(), severeInfections.toString()),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.white70,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('infection_history'.tr()),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Summary Statistics
              _buildSummaryStats(),
              
              const SizedBox(height: 20),
              
              // Filter Chips
              _buildFilterChips(),
              
              const SizedBox(height: 16),
              
              // Records List
              Expanded(
                child: _filteredRecords.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.history,
                              size: 64,
                              color: Colors.grey[400],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'no_records_found'.tr(),
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: _filteredRecords.length,
                        itemBuilder: (context, index) {
                          return _buildInfectionCard(_filteredRecords[index]);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}