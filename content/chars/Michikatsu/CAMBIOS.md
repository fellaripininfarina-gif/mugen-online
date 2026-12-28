# Cambios

- Daño emparejado con la mayoría de su tier (`build/dano_tier.py`): los `damage` de los HitDef se bajaron con un mapa monótono (factores en el cuantil 50 / 75 / 90: 0.7 / 0.53 / 0.86). Estados, comandos, animaciones y sprites sin cambios.
- Vuelve al juego (pedido del dueño), como otra versión de Kokushibo, tier 2.
- Transformación (var(2)) registrada en tiers.json.
- La regeneración (menos de 500 de vida y 3 barras) llenaba la vida entera; ahora recupera unos 180 puntos.
