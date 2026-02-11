# Core Directory

Uygulamanın genelinde kullanılan, feature-bağımsız altyapı kodları.

## Klasörler

*   **`config/`**:
    *   `tenant_config_provider.dart`: Uygulamanın hangi üniversite için çalıştığını belirleyen, `assets/config/tenant.json` dosyasını okuyan provider.
*   **`constants/`**:
    *   `api_constants.dart`: Backend API endpoint aksiyonları ve hata kodları.
    *   `storage_constants.dart`: Hive (Cache) key ve box isimleri.
*   **`network/`**:
    *   `network_service.dart`: Dio istemcisini yapılandıran, interceptor ekleyen servis.
*   **`theme/`**:
    *   `theme_engine/`: Renk paleti üreticisi ve kontrast hesaplayıcıları.
    *   `theme_provider.dart`: Uygulama temasını yöneten provider.
