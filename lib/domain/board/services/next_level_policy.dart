import '../value_objects/level_id.dart';

/// Resultado de resolver a dónde ir tras ganar un nivel. `sealed`: casos
/// mutuamente excluyentes que la pantalla de victoria traduce a navegación, sin
/// que ella conozca la regla que los produjo.
sealed class NextLevelOutcome {
  const NextLevelOutcome();
}

/// Hay un siguiente nivel jugable: la victoria ofrece el CTA "Siguiente nivel"
/// hacia [level].
class NextLevelReady extends NextLevelOutcome {
  final LevelId level;
  const NextLevelReady(this.level);
}

/// No quedan más niveles (se completó el último de la rampa): la victoria
/// celebra el fin de la campaña y solo ofrece volver al selector.
class CampaignComplete extends NextLevelOutcome {
  const CampaignComplete();
}

/// Puerto (DIP) que decide el siguiente paso tras una victoria a partir del
/// nivel recién ganado. La pantalla de victoria depende SOLO de esta abstracción
/// (como depende del `IAudioService`): navega según el [NextLevelOutcome] sin
/// conocer la regla concreta.
///
/// Alcance de #6: la SECUENCIA de niveles y el borde "último nivel". El gating
/// por Tier (#20) se enchufa después sustituyendo la implementación por una que
/// componga `ILevelCatalog` + `TierGating` (mismo puerto, sin tocar la UI: OCP);
/// esa variante podrá además devolver un tercer caso "siguiente bloqueado".
abstract interface class NextLevelPolicy {
  NextLevelOutcome nextAfter(LevelId current);
}
