import 'package:flutter/material.dart';
import '../models/service_model.dart';

class ServiceProvider extends ChangeNotifier {
  final List<ServiceModel> _services = [
    ServiceModel(id: 's1', name: 'Cuci Kering', icon: Icons.water_drop),
    ServiceModel(id: 's2', name: 'Setrika', icon: Icons.iron),
    ServiceModel(id: 's3', name: 'Cuci Komplit', icon: Icons.local_laundry_service),
    ServiceModel(id: 's4', name: 'Ekspres', icon: Icons.flash_on),
    ServiceModel(id: 's5', name: 'Karpet', icon: Icons.layers),
    ServiceModel(id: 's6', name: 'Dry Clean', icon: Icons.dry_cleaning),
  ];

  List<ServiceModel> get services => _services;
}