#!/bin/bash
# Récupère les fichiers Windows AMD64 de l'agent Medulla pour Python 3.14,
# vérifie leurs empreintes SHA-256, et les range comme sur
# agents.medulla-tech.io/3.0/win/downloads/ (python_modules/ pour les paquets).
#
# Sources officielles uniquement : python.org et PyPI.
# Prérequis : curl, python3 avec pip.
# Usage : ./fetch-python314-files.sh [dossier_sortie]   (défaut : ./downloads)
set -euo pipefail
OUT="${1:-downloads}"
mkdir -p "$OUT/python_modules"

# Installeur Python (empreinte publiée sur python.org)
PY_EXE="$OUT/python-3.14.10-amd64.exe"
PY_SHA=92480239264744fe0386a1bd8275786fefa126e3129e56a68e22b52c73329965
if ! echo "$PY_SHA  $PY_EXE" | sha256sum -c --quiet - 2>/dev/null; then
    curl -fsSL --retry 3 -o "$PY_EXE.part" https://www.python.org/ftp/python/3.14.10/python-3.14.10-amd64.exe
    mv -f "$PY_EXE.part" "$PY_EXE"
fi
echo "$PY_SHA  $PY_EXE" | sha256sum -c - || { echo "EMPREINTE INCORRECTE : $PY_EXE" >&2; exit 1; }

# Paquets Python (PyPI), empreintes vérifiées par pip (--require-hashes)
REQ="$(mktemp)"
trap 'rm -f "$REQ"' EXIT
cat > "$REQ" <<'REQS'
cffi==2.0.0 --hash=sha256:203a48d1fb583fc7d78a4c6655692963b860a417c0528492a6bc21f1aaefab25
charset_normalizer==3.4.3 --hash=sha256:73dc19b562516fc9bcf6e5d6e596df0b4eb98d87e4f79f3ae71840e6ed21361c
lmdb==1.7.5 --hash=sha256:4121908b2a635aac71c9ca80a45233829223d07d0265801f629c3bd275d1614c
lxml==6.0.1 --hash=sha256:911d0a2bb3ef3df55b3d97ab325a9ca7e438d5112c102b8495321105d25a441b
netifaces_plus==0.12.5 --hash=sha256:2c4ab6ce371c8e575d9504b0b6d75ab094f6fb4a9f649ff46185250d6c2daf62
pillow==11.3.0 --hash=sha256:a418486160228f64dd9e9efcd132679b7a02a5f22c982c78b6fc7dab3fefb635
pycares==4.11.0 --hash=sha256:23d50a0842e8dbdddf870a7218a7ab5053b68892706b3a391ecb3d657424d266
pycurl==7.45.7 --hash=sha256:8eab3a83670d83966c7a0df4fa02cf2272499966066bfaa810444c427cb653b0
pydantic==1.10.25 --hash=sha256:7b71ceb450d6c47b93a24f82039f0663254e36c01ff4247844259b908253b1e0
pyqt6_sip==13.10.2 --hash=sha256:3213bb6e102d3842a3bb7e59d5f6e55f176c80880ff0b39d0dac0cfe58313fb3
pywin32==311 --hash=sha256:3aca44c046bd2ed8c90de9cb8427f581c479e594e99b5c0bb19b29c10fd6cb87
pyyaml==6.0.3 --hash=sha256:4a2e8cebe2ff6ab7d1050ecd59c25d4c8bd7e6f400f5f82b96557ac0abafd0ac
setuptools==84.2.1 --hash=sha256:ca140b45d5325a9478f880e351484f62fef15f336462e449ca0c03c873d589c2
websockets==16.0 --hash=sha256:c0ee0e63f23914732c6d7e0cce24915c48f3f1512ec1d079ed01fc629dab269d
REQS
python3 -m pip download --quiet --no-deps --require-hashes -r "$REQ" \
    --only-binary=:all: --platform win_amd64 --python-version 3.14 \
    --implementation cp --abi cp314 --abi none -d "$OUT/python_modules"

# Contrôle final : chaque fichier attendu est présent avec la bonne empreinte
( cd "$OUT/python_modules" && sha256sum -c --quiet - <<'SUMS'
203a48d1fb583fc7d78a4c6655692963b860a417c0528492a6bc21f1aaefab25  cffi-2.0.0-cp314-cp314-win_amd64.whl
73dc19b562516fc9bcf6e5d6e596df0b4eb98d87e4f79f3ae71840e6ed21361c  charset_normalizer-3.4.3-cp314-cp314-win_amd64.whl
4121908b2a635aac71c9ca80a45233829223d07d0265801f629c3bd275d1614c  lmdb-1.7.5-cp314-cp314-win_amd64.whl
911d0a2bb3ef3df55b3d97ab325a9ca7e438d5112c102b8495321105d25a441b  lxml-6.0.1-cp314-cp314-win_amd64.whl
2c4ab6ce371c8e575d9504b0b6d75ab094f6fb4a9f649ff46185250d6c2daf62  netifaces_plus-0.12.5-cp314-cp314-win_amd64.whl
a418486160228f64dd9e9efcd132679b7a02a5f22c982c78b6fc7dab3fefb635  pillow-11.3.0-cp314-cp314-win_amd64.whl
23d50a0842e8dbdddf870a7218a7ab5053b68892706b3a391ecb3d657424d266  pycares-4.11.0-cp314-cp314-win_amd64.whl
8eab3a83670d83966c7a0df4fa02cf2272499966066bfaa810444c427cb653b0  pycurl-7.45.7-cp314-cp314-win_amd64.whl
7b71ceb450d6c47b93a24f82039f0663254e36c01ff4247844259b908253b1e0  pydantic-1.10.25-cp314-cp314-win_amd64.whl
3213bb6e102d3842a3bb7e59d5f6e55f176c80880ff0b39d0dac0cfe58313fb3  pyqt6_sip-13.10.2-cp314-cp314-win_amd64.whl
3aca44c046bd2ed8c90de9cb8427f581c479e594e99b5c0bb19b29c10fd6cb87  pywin32-311-cp314-cp314-win_amd64.whl
4a2e8cebe2ff6ab7d1050ecd59c25d4c8bd7e6f400f5f82b96557ac0abafd0ac  pyyaml-6.0.3-cp314-cp314-win_amd64.whl
ca140b45d5325a9478f880e351484f62fef15f336462e449ca0c03c873d589c2  setuptools-84.2.1-py3-none-any.whl
c0ee0e63f23914732c6d7e0cce24915c48f3f1512ec1d079ed01fc629dab269d  websockets-16.0-cp314-cp314-win_amd64.whl
SUMS
)
echo "Tous les fichiers sont présents et vérifiés dans $OUT"
