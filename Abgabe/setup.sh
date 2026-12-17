#!/usr/bin/env bash
# Baut die venv Abgabe/.venv aus requirements.txt und prueft sie.
# Aufruf:  ./setup.sh   oder   PYTHON=/Pfad/zu/python3.11 ./setup.sh
set -e
cd "$(dirname "$0")"
PY="${PYTHON:-python3.11}"
command -v "$PY" >/dev/null || {
  echo "Python 3.11 fehlt. Installieren oder PYTHON=/Pfad/zu/python3.11 ./setup.sh"
  exit 1
}
"$PY" -m venv .venv
source .venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
pip check
python -c "import cv2, numpy, mediapipe, onnxruntime; from rfdetr import RFDETRNano; print('Setup OK, cv2', cv2.__version__, 'numpy', numpy.__version__)"
echo "Aktivieren: source Abgabe/.venv/bin/activate   |   Start: python Abgabe/Pipeline.py"
