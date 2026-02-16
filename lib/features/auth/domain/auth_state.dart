enum AuthStatus {
  initial, // Uygulama yeni açıldı
  authenticated, // Giriş yapılı (Offline veya Online)
  unauthenticated, // Çıkış yapılmış
  loading // İşlem sürüyor
}

class AuthState {
  final AuthStatus status;
  final String? errorMessage;
  final bool isOfflineMode; // "Şu an eski veriyi görüyorsun" uyarısı için
  final String? studentName;

  AuthState({
    required this.status,
    this.errorMessage,
    this.isOfflineMode = false,
    this.studentName,
  });

  // Kopyalama metodu (Immutable state için)
  AuthState copyWith({
    AuthStatus? status,
    String? errorMessage,
    bool? isOfflineMode,
    String? studentName,
  }) {
    return AuthState(
      status: status ?? this.status,
      errorMessage: errorMessage,
      isOfflineMode: isOfflineMode ?? this.isOfflineMode,
      studentName: studentName ?? this.studentName,
    );
  }
}
