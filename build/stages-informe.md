# Escenarios: optimización para la web

Pack original `Stages_Pack__7.rar` (20 escenarios). Se conservan los 12 de estilo anime / ilustración 2D;
se descartaron los de aspecto realista o 3D (Cyberpunk 2077 SOM, Hulle Granz Cathedral, Queen Zenobia's central hall,
War Hammer Titan, Brotherhood of the Silent Sorrow, Zero Jungle, TheUnknownVP, Kanto).

Se genera con `build/optimize_stage.py` (imágenes: SFF v1→v2 sin pérdida, PNG8 recomprimido sin pérdida, PNG24/32 a paleta
de 256 colores solo si PSNR ≥ 33 dB; música: mp3 192 kbps → Ogg Vorbis 40 kbps, 32 kHz estéreo). Los resultados están
versionados en `content/stages/` y `content/sound/`; las miniaturas (`build/stage-thumbs/`) las arma `build/stage_thumb.py`.

| Escenario | Imagen antes (MB) | Imagen después (MB) | Música antes (MB) | Música después (MB) |
|---|---:|---:|---:|---:|
| Mountainpath | 5.8 | 3.4 | 6.3 | 1.3 |
| Protolexas Hemisphere | 10.7 | 5.6 | 6.2 | 1.3 |
| Akai Tsuki Night | 8.9 | 4.5 | 6.3 | 1.4 |
| Memorial Sunset | 4.3 | 1.6 | 24.6 | 5.8 |
| Kona Park | 4.0 | 2.1 | 21.9 | 4.4 |
| Great Canyon Sunset | 1.0 | 0.1 | 5.6 | 0.9 |
| Witch on the Holy Night | 4.1 | 1.4 | 9.2 | 1.9 |
| Midnight Stratosphere | 15.1 | 8.7 | 6.1 | 1.4 |
| Tailed Beast Ruins | 14.8 | 5.5 | 4.5 | 0.9 |
| Comet Rain | 30.4 | 15.5 | 4.8 | 1.0 |
| Kaneki Mad World | 4.2 | 3.6 | 5.0 | 1.1 |
| Rooftop | 0.9 | 0.5 | 7.2 | 1.8 |
| **Total** | **104.3** | **52.4** | **107.6** | **23.4** |

Los mapas solo se descargan cuando salen sorteados (la descarga es por demanda; el motor lee únicamente los `.def` al arrancar).
