import 'dart:convert';
import 'package:http/http.dart' as http;

class NominatimService {
  static const String _baseUrl = 'https://nominatim.openstreetmap.org';
  
  static Future<String> reverseGeocode(double latitude, double longitude) async {
    try {
      final url = Uri.parse(
        '$_baseUrl/reverse?format=json&lat=$latitude&lon=$longitude&zoom=18&addressdetails=1'
      );
      
      final response = await http.get(
        url,
        headers: {
          'User-Agent': 'FlutterCameraLocationApp/1.0',
        },
      );
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        // Build detailed address from Nominatim response
        if (data['address'] != null) {
          final address = data['address'];
          List<String> parts = [];
          
          // Add components in order of specificity
          if (address['house_number'] != null) parts.add(address['house_number']);
          if (address['road'] != null) parts.add(address['road']);
          if (address['neighbourhood'] != null) parts.add(address['neighbourhood']);
          if (address['suburb'] != null) parts.add(address['suburb']);
          if (address['city'] != null) parts.add(address['city']);
          if (address['state'] != null) parts.add(address['state']);
          if (address['postcode'] != null) parts.add(address['postcode']);
          if (address['country'] != null) parts.add(address['country']);
          
          if (parts.isNotEmpty) {
            return parts.join(', ');
          }
        }
        
        // Fallback to display_name if address parsing fails
        if (data['display_name'] != null) {
          return data['display_name'];
        }
      }
      
      return 'Unknown Location';
    } catch (e) {
      print('Nominatim geocoding error: $e');
      return 'Unknown Location';
    }
  }
}
