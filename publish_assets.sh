#!/bin/bash
# 에셋 릴리스 배포
# 사용: ./publish_assets.sh v2
set -euo pipefail
cd "$(dirname "$0")"

TAG="${1:-}"
if [[ -z "$TAG" ]]; then
  echo "usage: $0 <tag>   예: $0 v2"
  exit 1
fi

SRC_DEFAULT="$(pwd)/assets"
SRC="${DESKTOP_MONSTER_ASSETS_SRC:-$SRC_DEFAULT}"
if [[ ! -d "$SRC/digimon" ]]; then
  # 코드 레포 쪽 레거시 경로 폴백
  LEGACY="$(cd ../digimon_damagozzi/desktop-monster/assets 2>/dev/null && pwd || true)"
  if [[ -n "$LEGACY" && -d "$LEGACY/digimon" ]]; then
    SRC="$LEGACY"
  fi
fi
if [[ ! -d "$SRC/digimon" ]]; then
  echo "에셋 소스에 digimon/ 이 없어: $SRC"
  echo "DESKTOP_MONSTER_ASSETS_SRC 를 지정하거나 이 레포 assets/ 를 채워줘."
  exit 1
fi

echo "==> sync from $SRC"
mkdir -p assets
rsync -a --delete --exclude '.DS_Store' --exclude '*_backup*' --exclude '.*' "$SRC/" assets/

echo "==> manifest"
python3 - <<PY
import json, time
from pathlib import Path
root = Path('assets')
files = []
for p in sorted(root.rglob('*')):
    if not p.is_file() or p.name.startswith('.'):
        continue
    if '_backup' in p.parts:
        continue
    files.append({'path': p.relative_to(root).as_posix(), 'size': p.stat().st_size})
manifest = {
    'version': '${TAG}',
    'tag': '${TAG}',
    'generated_at': time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime()),
    'file_count': len(files),
    'total_bytes': sum(f['size'] for f in files),
    'zip': 'assets.zip',
}
Path('manifest.json').write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(manifest['file_count'], 'files', manifest['total_bytes'], 'bytes')
PY

echo "==> zip"
rm -f assets.zip
zip -r -q assets.zip assets -x '*.DS_Store' -x '*_backup*'
ls -lh assets.zip manifest.json

REPO="${DESKTOP_MONSTER_ASSET_REPO:-HongMMA/digimon-damagozzi-assets}"
echo "==> release $TAG → $REPO"
if ! gh release view "$TAG" --repo "$REPO" >/dev/null 2>&1; then
  gh release create "$TAG" assets.zip manifest.json \
    --repo "$REPO" \
    --title "Assets $TAG" \
    --notes "Desktop Monster asset pack $TAG"
else
  gh release upload "$TAG" assets.zip manifest.json --repo "$REPO" --clobber
fi

echo "완료: https://github.com/$REPO/releases/tag/$TAG"
