import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_doc_scanner/utils/scanner_mode_enum.dart';

import 'flutter_doc_scanner_platform_interface.dart';

/// An implementation of [FlutterDocScannerPlatform] that uses method channels.
class MethodChannelFlutterDocScanner extends FlutterDocScannerPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('flutter_doc_scanner');

  @override
  Future<String?> getPlatformVersion() async {
    final version =
        await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }

  @override
  Future<dynamic> getScanDocuments(
      [int page = 1, ScannerMode mode = ScannerMode.full]) async {
    final data = await methodChannel.invokeMethod<dynamic>(
      'getScanDocuments',
      {
        'page': page,
        'mode': mode.name,
      },
    );
    return data;
  }

  @override
  Future<dynamic> getScannedDocumentAsImages(
      [int page = 1, ScannerMode mode = ScannerMode.full]) async {
    final data = await methodChannel.invokeMethod<dynamic>(
      'getScannedDocumentAsImages',
      {
        'page': page,
        'mode': mode.name,
      },
    );
    return data;
  }

  @override
  Future<dynamic> getScannedDocumentAsPdf(
      [int page = 1, ScannerMode mode = ScannerMode.full]) async {
    final data = await methodChannel.invokeMethod<dynamic>(
      'getScannedDocumentAsPdf',
      {
        'page': page,
        'mode': mode.name,
      },
    );
    return data;
  }

  @override
  Future<dynamic> getScanDocumentsUri(
      [int page = 1, ScannerMode mode = ScannerMode.full]) async {
    final data = await methodChannel.invokeMethod<dynamic>(
      'getScanDocumentsUri',
      {
        'page': page,
        'mode': mode.name,
      },
    );
    return data;
  }
}
