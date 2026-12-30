# Cambios

- Agregado al juego, comprimido (sprites sin uso fuera, sonidos a Ogg).
- Serie: Dragon Ball. Tier S asignado en `content/data/tiers.json`.
- Transformación: ninguna registrada (arranca ya en su forma final).
- Daño base revisado con `build/dano_tier.py`.
- `pose.png`: la pose de guardia no está en la animación 0.
- Ya muere (se quitó el LifeSet que lo dejaba en 1 de vida) y el contraataque bajó de 30 % a 15 % (pedido del usuario). El esquive queda en 70 %.
- Se quitó el ataque doble propio (AttackMulSet 2 → 1): ahora pega según su tier (pedido del usuario).
