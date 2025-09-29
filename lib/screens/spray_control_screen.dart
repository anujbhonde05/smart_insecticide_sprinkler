import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';
import '../services/mqtt_service.dart';

class SprayControlScreen extends StatefulWidget {
  const SprayControlScreen({super.key});

  @override
  State<SprayControlScreen> createState() => _SprayControlScreenState();
}

class _SprayControlScreenState extends State<SprayControlScreen> {
  @override
  void initState() {
    super.initState();
    // Initialize MQTT connection when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<MqttService>(context, listen: false).initializeMqtt();
    });
  }

  Widget _buildConnectionStatus(MqttService mqttService) {
    Color statusColor;
    IconData statusIcon;
    
    if (mqttService.isConnected) {
      statusColor = Colors.green;
      statusIcon = Icons.wifi;
    } else {
      statusColor = Colors.red;
      statusIcon = Icons.wifi_off;
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: statusColor),
      ),
      child: Row(
        children: [
          Icon(statusIcon, color: statusColor, size: 32),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'mqtt_connection'.tr(),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: statusColor,
                  ),
                ),
                Text(
                  mqttService.connectionStatus,
                  style: TextStyle(color: statusColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModeSelector(MqttService mqttService) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'spray_mode'.tr(),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => mqttService.setSprayMode(SprayMode.manual),
                  icon: const Icon(Icons.touch_app),
                  label: Text('manual_mode'.tr()),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mqttService.currentMode == SprayMode.manual
                        ? Theme.of(context).colorScheme.primary
                        : Colors.grey,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => mqttService.setSprayMode(SprayMode.auto),
                  icon: const Icon(Icons.smart_toy),
                  label: Text('auto_mode'.tr()),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mqttService.currentMode == SprayMode.auto
                        ? Theme.of(context).colorScheme.primary
                        : Colors.grey,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentStatus(MqttService mqttService) {
    Color statusColor;
    IconData statusIcon;
    String statusText;

    switch (mqttService.currentStatus) {
      case SprayStatus.spraying:
        statusColor = Colors.green;
        statusIcon = Icons.water_drop;
        statusText = 'spraying_active'.tr();
        break;
      case SprayStatus.paused:
        statusColor = Colors.orange;
        statusIcon = Icons.pause_circle;
        statusText = 'spraying_paused'.tr();
        break;
      case SprayStatus.stopped:
        statusColor = Colors.red;
        statusIcon = Icons.stop_circle;
        statusText = 'spraying_stopped'.tr();
        break;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: statusColor, width: 2),
      ),
      child: Column(
        children: [
          Icon(statusIcon, size: 64, color: statusColor),
          const SizedBox(height: 16),
          Text(
            'current_status'.tr(),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            statusText,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: statusColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButtons(MqttService mqttService) {
    return Column(
      children: [
        // Start/Stop Button
        SizedBox(
          width: double.infinity,
          height: 60,
          child: ElevatedButton.icon(
            onPressed: mqttService.currentStatus == SprayStatus.spraying
                ? mqttService.stopSpray
                : mqttService.startSpray,
            icon: Icon(
              mqttService.currentStatus == SprayStatus.spraying
                  ? Icons.stop
                  : Icons.play_arrow,
              size: 32,
            ),
            label: Text(
              mqttService.currentStatus == SprayStatus.spraying
                  ? 'stop_spray'.tr()
                  : 'start_spray'.tr(),
              style: const TextStyle(fontSize: 18),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: mqttService.currentStatus == SprayStatus.spraying
                  ? Colors.red
                  : Colors.green,
              foregroundColor: Colors.white,
            ),
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Pause Button (only show when spraying)
        if (mqttService.currentStatus == SprayStatus.spraying)
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: mqttService.pauseSpray,
              icon: const Icon(Icons.pause),
              label: Text('pause_spray'.tr()),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
              ),
            ),
          ),
        
        // Resume Button (only show when paused)
        if (mqttService.currentStatus == SprayStatus.paused)
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: mqttService.startSpray,
              icon: const Icon(Icons.play_arrow),
              label: Text('resume_spray'.tr()),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('spray_control'.tr()),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      
      body: Consumer<MqttService>(
        builder: (context, mqttService, child) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Connection Status
                  _buildConnectionStatus(mqttService),
                  
                  const SizedBox(height: 20),
                  
                  // Mode Selector
                  _buildModeSelector(mqttService),
                  
                  const SizedBox(height: 20),
                  
                  // Current Status
                  _buildCurrentStatus(mqttService),
                  
                  const SizedBox(height: 24),
                  
                  // Control Buttons
                  _buildControlButtons(mqttService),
                  
                  const Spacer(),
                  
                  // Instructions
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.info, color: Colors.blue),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'spray_instructions'.tr(),
                            style: const TextStyle(color: Colors.blue),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}