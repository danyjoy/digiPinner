import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class LocationUtils {
  static Future<void> openInGoogleMaps(
    double latitude,
    double longitude,
  ) async {
    final url =
        'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';
    // Use url_launcher package to open the URL
    // Make sure to add url_launcher to your pubspec.yaml
    // import 'package:url_launcher/url_launcher.dart';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      throw 'Could not launch Google Maps';
    }
  }

  static Future<String> getGoogleMapsUrl(
    double latitude,
    double longitude,
  ) async {
    final url =
        'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';
    return url;
  }

  static Map<String, LocationAccuracyScale> getLocationAccuracyString(
    double accuarcy,
  ) {
    String accuracystring = '';
    LocationAccuracyScale locationAccuracy = LocationAccuracyScale.veryPoor;
    if (accuarcy <= 4) {
      accuracystring = 'Best ⭐️';
      locationAccuracy = LocationAccuracyScale.best;
    } else if (accuarcy <= 8) {
      accuracystring = 'Fine ✅';
      locationAccuracy = LocationAccuracyScale.fine;
    } else if (accuarcy > 9 && accuarcy <= 12) {
      accuracystring = 'Acceptable ⚠️';
      locationAccuracy = LocationAccuracyScale.acceptable;
    } else if (accuarcy > 12 && accuarcy <= 20) {
      accuracystring = 'Poor ❗️';
      locationAccuracy = LocationAccuracyScale.poor;
    } else {
      accuracystring = 'Very Poor ❌';
      locationAccuracy = LocationAccuracyScale.veryPoor;
    }
    return {accuracystring: locationAccuracy};
  }
}

enum LocationAccuracyScale { best, fine, acceptable, poor, veryPoor }
