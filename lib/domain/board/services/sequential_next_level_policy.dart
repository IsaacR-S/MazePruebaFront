import '../value_objects/level_id.dart';
import 'next_level_policy.dart';

/// Implementación lineal por defecto (pre-#20): los niveles se juegan en orden
/// `1..totalLevels` y todos quedan disponibles al avanzar. Es dominio puro y sin
/// estado, apta como Null-Object del puerto para que la UI y los tests funcionen
/// sin componer el catálogo real.
///
/// Cuando #20 aporte el catálogo curado + gating por Tier, el composition root
/// sustituirá este stub por una policy apoyada en `ILevelCatalog`/`TierGating`
/// (mismo `NextLevelPolicy`), igual que `audioServiceProvider` pasa del
/// `SilentAudioService` al real en `main`.
class SequentialNextLevelPolicy implements NextLevelPolicy {
  /// Cantidad de niveles de la rampa. Espeja el grid del selector (12 hoy);
  /// #20 lo hará dinámico sirviéndolo desde el catálogo.
  final int totalLevels;

  const SequentialNextLevelPolicy({this.totalLevels = 12});

  @override
  NextLevelOutcome nextAfter(LevelId current) {
    final next = current.number + 1;
    if (next > totalLevels) return const CampaignComplete();
    return NextLevelReady(LevelId('$next'));
  }
}
