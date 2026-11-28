/// Ödüllü reklamın sonucu.
enum AdResult {
  /// Reklam sonuna kadar izlendi.
  rewarded,

  /// Reklam erken kapatıldı.
  dismissed,

  /// Reklam yüklenemedi (internet yok ya da gösterilecek reklam yok).
  unavailable,
}

/// Ödüllü reklamlar. ŞİMDİLİK KAPALI: reklam SDK'sı projede yok ve `Game.adLocks` false.
///
/// Açmak için: `flutter pub add google_mobile_ads`, AdMob uygulama kimliğini AndroidManifest.xml ve
/// Info.plist'e ekle, bu sınıfı RewardedAd ile doldur (yükle, göster, ödül geri çağrısı),
/// sonra `--dart-define=AD_LOCKS=true` ile derle.
class Ads {
  /// Testlerde false yapılır: reklam gösterilmeden "izlendi" sayılır.
  static bool enabled = true;

  static Future<void> init() async {}

  /// Ödüllü reklamı gösterir; kapandığında sonucu döndürür. SDK olmadığı için hemen "izlendi" döner.
  static Future<AdResult> showRewarded() async => AdResult.rewarded;
}
