import 'package:flutter/material.dart';
import 'package:qr_scan/models/scan_model.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> utilsLaunchUrl(BuildContext context, ScanModel scan) async {
  final url = Uri.parse(scan.valor);
  if (scan.tipus == 'http') {
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }else{
    Navigator.pushNamed(context, 'mapa', arguments: scan);
  }
}
