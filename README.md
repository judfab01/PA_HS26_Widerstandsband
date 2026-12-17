# Pose Tracking bei Fitnessübungen

Projektarbeit (ZHAW School of Engineering). Aus einem Video der Übung Reverse Butterfly mit
Widerstandsband bestimmt `Abgabe/Pipeline.py` Gelenkwinkel, Bandkraft und Schultermoment.
Zwei Pose-Modelle stehen zur Wahl: MediaPipe und InstantHMR.

## 1. Voraussetzungen

| Was | Anforderung |
|---|---|
| Betriebssystem | macOS ab Version 14 auf Apple Silicon (getestet). Windows x64: Pakete auflösbar |
| Nicht unterstützt | Intel-Mac (kein passendes MediaPipe-Paket) |
| Python | 3.11 |
| Weiteres | Git, Internet für die Installation und den ersten Start, `Modelle.zip` (nur InstantHMR) |

## 2. Repository holen

```bash
git clone https://github.com/judfab01/PA_HS26_Widerstandsband.git
cd PA_HS26_Widerstandsband
```

In VSCode: `File > Open Folder` und den Ordner `PA_HS26_Widerstandsband` öffnen.

## 3. Ordnerstruktur

```text
PA_HS26_Widerstandsband/
├── README.md
└── Abgabe/
    ├── Pipeline.py
    ├── requirements.txt
    ├── setup.sh
    ├── instanthmr/                       InstantHMR-Code (mit __init__.py und Lizenzen)
    └── models/
        ├── pose_landmarker_heavy.task    MediaPipe-Modell (wird automatisch geladen)
        └── instanthmr.onnx               InstantHMR-Gewichte
```

`instanthmr/` und `instanthmr.onnx` sind nicht im Repository (Dateigrösse) und werden separat
bezogen:

1. `Modelle.zip` herunterladen: <https://zhaw-my.sharepoint.com/:f:/g/personal/judfab01_students_zhaw_ch/cgqAlaN0iollTKLQuY5b8dJ3EgUDE-TGccNrBGYz-7bqpn_h5w>
2. ZIP durch Doppelklick entpacken (Windows: Rechtsklick, `Alle extrahieren`). Es entsteht ein
   Ordner mit `instanthmr/` und `models/`.
3. **Vor dem ersten Start** beide Ordner in den Ordner `Abgabe/` des geklonten Repositorys ziehen.
4. Prüfen: `Abgabe/instanthmr/__init__.py` und `Abgabe/models/instanthmr.onnx` müssen existieren.

`pose_landmarker_heavy.task` lädt `Pipeline.py` beim ersten Start mit MediaPipe selbst herunter.

## 4. Virtuelle Umgebung einrichten

Alle Befehle im Terminal, ausgehend vom Ordner `PA_HS26_Widerstandsband`.

**macOS**

Zuerst prüfen, ob Python 3.11 vorhanden ist:

```bash
python3.11 --version
```

Wird eine Version angezeigt:

```bash
cd Abgabe
./setup.sh
cd ..
```

Meldet der Befehl `command not found`, eine der beiden Varianten wählen.

Mit Homebrew:

```bash
brew install python@3.11
cd Abgabe
./setup.sh
cd ..
```

Mit Anaconda oder Miniconda:

```bash
conda create -n py311 python=3.11 -y
cd Abgabe
PYTHON="$(conda run -n py311 which python)" ./setup.sh
cd ..
```

Erfolgsmeldung: `Setup OK`. Danach die Umgebung aktivieren:

```bash
source Abgabe/.venv/bin/activate
```

**Windows**

```powershell
py -3.11 -m venv Abgabe\.venv
Abgabe\.venv\Scripts\Activate.ps1
pip install -r Abgabe\requirements.txt
```

In VSCode unter Windows den Interpreter manuell wählen (`Python: Select Interpreter`).

## 5. Starten

```bash
python Abgabe/Pipeline.py
```

Das Skript fragt Modell, Quelle (Videodatei oder Kamera), Körpergewicht und Bandstränge ab.
Alternativ startet der Run-Button in VSCode dieselbe Abfrage.

## 6. Ausgabe

| Modell | Ordner | Inhalt |
|---|---|---|
| MediaPipe | `Abgabe/output_MediaPipe/` | CSV, SegDev-CSV, Meta-JSON |
| InstantHMR | `Abgabe/output_InstantHMR/` | CSV, SegDev-CSV, Meta-JSON |

## 7. Einschränkung bei eigenen Videos

Die Segmentlängen in `Pipeline.py` (`SEGMENT_LENGTHS`) gelten nur für die im Bericht gefilmte
Person. Für andere Personen müssen sie neu gemessen und eingetragen werden.

**Aufnahmeprotokoll:** Zu Beginn die Hände auf Schulterhöhe kurz ruhig halten, damit das Band
genullt wird (Taste `c` nullt neu).

## 8. Fehlerbehebung

| Meldung | Lösung |
|---|---|
| `Python 3.11 fehlt` | Python 3.11 installieren oder `PYTHON=...` setzen |
| `permission denied: ./setup.sh` | `bash setup.sh` |
| `... braucht mediapipe / onnxruntime` | venv aktivieren (Schritt 4) |
| `InstantHMR-Ordner nicht gefunden` | `Modelle.zip` nach `Abgabe/` entpacken (Abschnitt 3) |

## 9. Lizenzen

- InstantHMR (Code): Apache 2.0, siehe `Abgabe/instanthmr/LICENSE`
- InstantHMR (Gewichte): SAM License, siehe `Abgabe/instanthmr/LICENSE-SAM`
- Quelle InstantHMR: https://github.com/mohamdev/InstantHMR
