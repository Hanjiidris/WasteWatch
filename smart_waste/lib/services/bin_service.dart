import '../models/user_model.dart';

class BinService {
  static Future<List<Bin>> getBins() async {
    // Simulate API call
    await Future.delayed(Duration(seconds: 1));

    // Mock data - in real app, fetch from your API
    return [
      Bin(
        id: '001',
        location: 'Main Street & 1st Ave',
        latitude: 40.7128,
        longitude: -74.0060,
        fillLevel: 0.85,
        weight: 45.2,
        status: BinStatus.full,
        lastUpdated: DateTime.now().subtract(Duration(minutes: 5)),
      ),
      Bin(
        id: '002',
        location: 'Central Park North',
        latitude: 40.7829,
        longitude: -73.9654,
        fillLevel: 0.45,
        weight: 23.1,
        status: BinStatus.halfFull,
        lastUpdated: DateTime.now().subtract(Duration(minutes: 15)),
      ),
      Bin(
        id: '003',
        location: 'Times Square',
        latitude: 40.7580,
        longitude: -73.9855,
        fillLevel: 0.15,
        weight: 8.7,
        status: BinStatus.empty,
        lastUpdated: DateTime.now().subtract(Duration(minutes: 30)),
      ),
      Bin(
        id: '004',
        location: 'Brooklyn Bridge',
        latitude: 40.7061,
        longitude: -73.9969,
        fillLevel: 0.0,
        weight: 0.0,
        status: BinStatus.offline,
        lastUpdated: DateTime.now().subtract(Duration(hours: 2)),
      ),
      Bin(
        id: '005',
        location: 'Wall Street',
        latitude: 40.7074,
        longitude: -74.0113,
        fillLevel: 0.92,
        weight: 52.3,
        status: BinStatus.full,
        lastUpdated: DateTime.now().subtract(Duration(minutes: 8)),
      ),
    ];
  }

  static Future<Bin?> getBinById(String id) async {
    final bins = await getBins();
    return bins.firstWhere((bin) => bin.id == id);
  }
}
