import 'package:farmer_eats/core/network/api_client.dart';
import 'package:farmer_eats/core/storage/storage_service.dart';
import 'package:farmer_eats/core/storage/secure_storage_service.dart';

class ServiceLocator {
  ServiceLocator._();

  static final ServiceLocator _instance = ServiceLocator._();
  static ServiceLocator get instance => _instance;

  late final StorageService storageService;
  late final SecureStorageService secureStorageService;
  late final ApiClient apiClient;

  Future<void> init() async {
    // Storage
    storageService = StorageService();
    await storageService.init();

    // Secure Storage
    secureStorageService = SecureStorageService();

    // Network
    apiClient = ApiClient();
  }
}
