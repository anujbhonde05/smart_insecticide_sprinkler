import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:camera/camera.dart';
import 'package:permission_handler/permission_handler.dart';

class DiseaseDetectionScreen extends StatefulWidget {
  const DiseaseDetectionScreen({super.key});

  @override
  State<DiseaseDetectionScreen> createState() => _DiseaseDetectionScreenState();
}

class _DiseaseDetectionScreenState extends State<DiseaseDetectionScreen> {
  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  bool _isCameraInitialized = false;
  bool _isProcessing = false;
  String _scanResult = '';

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    // Request camera permission
    final status = await Permission.camera.request();
    if (status != PermissionStatus.granted) {
      setState(() {
        _scanResult = 'camera_permission_denied'.tr();
      });
      return;
    }

    try {
      _cameras = await availableCameras();
      if (_cameras!.isNotEmpty) {
        _cameraController = CameraController(
          _cameras![0],
          ResolutionPreset.medium,
        );
        
        await _cameraController!.initialize();
        if (mounted) {
          setState(() {
            _isCameraInitialized = true;
          });
        }
      }
    } catch (e) {
      setState(() {
        _scanResult = 'camera_initialization_failed'.tr();
      });
    }
  }

  Future<void> _captureAndAnalyze() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return;
    }

    setState(() {
      _isProcessing = true;
    });

    try {
      final image = await _cameraController!.takePicture();
      
      // Simulate AI processing delay
      await Future.delayed(const Duration(seconds: 2));
      
      // Mock disease detection result
      final List<String> mockResults = [
        'healthy_plant'.tr(),
        'mild_infection_detected'.tr(),
        'moderate_infection_detected'.tr(),
        'severe_infection_detected'.tr(),
      ];
      
      final result = mockResults[DateTime.now().millisecond % mockResults.length];
      
      setState(() {
        _scanResult = result;
        _isProcessing = false;
      });
      
      // Show result dialog
      _showResultDialog(result);
      
    } catch (e) {
      setState(() {
        _scanResult = 'capture_failed'.tr();
        _isProcessing = false;
      });
    }
  }

  void _showResultDialog(String result) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('scan_result'.tr()),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _getResultIcon(result),
              size: 64,
              color: _getResultColor(result),
            ),
            const SizedBox(height: 16),
            Text(
              result,
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              'scan_recommendation'.tr(),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('ok'.tr()),
          ),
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

  IconData _getResultIcon(String result) {
    if (result.contains('healthy')) return Icons.check_circle;
    if (result.contains('mild')) return Icons.warning;
    if (result.contains('moderate')) return Icons.error;
    return Icons.dangerous;
  }

  Color _getResultColor(String result) {
    if (result.contains('healthy')) return Colors.green;
    if (result.contains('mild')) return Colors.orange;
    if (result.contains('moderate')) return Colors.red;
    return Colors.red[900]!;
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('disease_detection'.tr()),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      
      body: Column(
        children: [
          // Camera Preview
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              color: Colors.black,
              child: _isCameraInitialized
                  ? CameraPreview(_cameraController!)
                  : Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'initializing_camera'.tr(),
                            style: const TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
            ),
          ),
          
          // Controls
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Status
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.info,
                          size: 32,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _isProcessing
                              ? 'analyzing_image'.tr()
                              : _scanResult.isEmpty
                                  ? 'ready_to_scan'.tr()
                                  : _scanResult,
                          style: Theme.of(context).textTheme.titleMedium,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Capture Button
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton.icon(
                      onPressed: _isProcessing || !_isCameraInitialized 
                          ? null 
                          : _captureAndAnalyze,
                      icon: _isProcessing
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : const Icon(Icons.camera_alt, size: 32),
                      label: Text(
                        _isProcessing 
                            ? 'processing'.tr() 
                            : 'capture_analyze'.tr(),
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Instructions
                  Text(
                    'capture_instructions'.tr(),
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}