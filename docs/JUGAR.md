# MUGEN Online — cómo jugar

1. Descomprimí la carpeta y abrí `Ikemen_GO.exe`.
2. El primer arranque crea `save/config.ini` con tus opciones.

## 1vs1 online (por ahora con el menú por defecto del motor)

- **Quien crea la partida (host)**: debe tener abierto el puerto TCP **7500** en el
  router, o usar una red virtual (Tailscale, ZeroTier o Radmin VPN) junto con el otro
  jugador. Entra a *Network* > *Host Game*.
- **Quien se une**: *Network* > *Join Game* > *New Address* y escribe la IP del host.
- Ambos tienen que usar **exactamente el mismo paquete** (mismo `BUILD.txt`, mismos
  personajes y escenarios).

## Personajes y escenarios

- Personajes: carpeta `chars/`, registrados en `data/select.def`.
- Escenarios: carpeta `stages/`.

El personaje *Kung Fu Man* (`chars/kfm`) es el personaje de prueba que trae el motor; se
puede quitar cuando haya personajes propios.
