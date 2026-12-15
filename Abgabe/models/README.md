# Modelldateien

| Datei | Modell | Bezug |
|---|---|---|
| `pose_landmarker_heavy.task` | MediaPipe Pose Landmarker (heavy) | wird von `Pipeline.py` beim ersten Start automatisch heruntergeladen |
| `instanthmr.onnx` | InstantHMR | nicht in `pip` enthalten, Bezugsquelle und Grösse: [ergänzen] |

Modelldateien sind in `.gitignore` ausgeschlossen. Dateien unter 100 MiB gezielt mit `git add -f`
aufnehmen, grössere als GitHub Release ablegen.

InstantHMR-Code (Ordner mit `instanthmr/__init__.py`): Pfad über die Umgebungsvariable
`INSTANTHMR_DIR` setzen, sonst fragt `Pipeline.py` danach.
