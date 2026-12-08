#!/usr/bin/env bash
# Espera la ejecución de CI del commit actual (o del id dado) y resume el resultado:
# estado y duración de cada job, más las líneas clave de las pruebas (OK/FALLA/errores).
# Uso: tools/ci-estado.sh [run_id] [minutos_máx=9]
set -uo pipefail
REPO="fellaripininfarina-gif/mugen-online"
id="${1:-}"; max="${2:-9}"
if [[ -z "$id" ]]; then
	sha=$(git rev-parse HEAD)
	for _ in $(seq 1 12); do
		id=$(gh api "repos/$REPO/actions/runs?head_sha=$sha&per_page=1" -q '.workflow_runs[0].id' 2>/dev/null)
		[[ -n "$id" && "$id" != "null" ]] && break; sleep 10
	done
fi
[[ -z "$id" || "$id" == "null" ]] && { echo "no hay ejecución para este commit"; exit 2; }
end=$(( $(date +%s) + max * 60 ))
while :; do
	st=$(gh api "repos/$REPO/actions/runs/$id" -q '.status')
	[[ "$st" == completed || $(date +%s) -ge $end ]] && break
	sleep 20
done
gh api "repos/$REPO/actions/runs/$id" -q '"Ejecución \(.id): \(.status) \(.conclusion // "")"'
gh api "repos/$REPO/actions/runs/$id/jobs" -q '.jobs[] | "  \(.name): \(.status) \(.conclusion // "") \(if .completed_at then ((.completed_at|fromdate) - (.started_at|fromdate)) / 60 | floor | tostring + " min" else "" end)"'
for j in $(gh api "repos/$REPO/actions/runs/$id/jobs" -q '.jobs[] | select(.status=="completed") | .id'); do
	gh api "repos/$REPO/actions/jobs/$j/logs" 2>/dev/null | sed 's/^[^ ]*Z //' |
		grep -E 'FALLA|FALLÓ|E2E OK|optimizado desde la caché|==> optimizando|se omite la prueba|Error:|error:|##\[error\]' | grep -v '^\[command\]' | cut -c1-200 | head -15
done
[[ "$st" == completed ]] || { echo "(sigue en curso; volver a correr: tools/ci-estado.sh $id)"; exit 3; }
