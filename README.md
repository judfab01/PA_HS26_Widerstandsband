# PA_HS26_Widerstandsband

Projektarbeit "Pose Tracking bei Fitnessübungen" (Reverse Butterfly mit Widerstandsband).
Eine Pipeline, zwei Modelle: MediaPipe und InstantHMR.

## Voraussetzungen

- Python 3.11 (so getestet, macOS arm64)
- InstantHMR (nur für dieses Modell): Code-Ordner mit `instanthmr/__init__.py` und `instanthmr.onnx`, siehe `Abgabe/models/README.md`

## Setup

```bash
git clone https://github.com/judfab01/PA_HS26_Widerstandsband
cd PA_HS26_Widerstandsband/Abgabe
./setup.sh
```

Ohne `python3.11` im Pfad:

```bash
PYTHON=/Pfad/zu/python3.11 ./setup.sh
```

`setup.sh` legt `Abgabe/.venv` an, installiert `requirements.txt` (feste Versionen), prüft mit
`pip check` und testet die Importe. Meldung bei Erfolg: `Setup OK`.

## Start

```bash
source Abgabe/.venv/bin/activate
python Abgabe/Pipeline.py                      # Abfrage: Modell, Quelle, Optionen
python Abgabe/Pipeline.py --estimator mediapipe  --video <Datei> --no-show
python Abgabe/Pipeline.py --estimator instanthmr --video <Datei> --no-show
```

VSCode wählt die venv über `.vscode/settings.json` automatisch.

Ausgabe: `Abgabe/output_MediaPipe/` bzw. `Abgabe/output_InstantHMR/` (CSV, SegDev-CSV, Meta-JSON).

## Hinweise

- Das gewählte Modell muss in der aktiven venv installiert sein, sonst bricht `Pipeline.py` mit einer Meldung ab.
- `requirements.txt` entspricht den Versionen, mit denen die Resultate im Bericht erzeugt wurden
  (mediapipe 0.10.35, onnxruntime 1.31.0, rfdetr 1.11.2, opencv 5.0.0.93, numpy 2.4.6).
