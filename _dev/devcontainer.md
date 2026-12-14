# Codespaces & Devcontainer

## Generierte Devcontainer (examples, templates, labs)

Für Workshops und schnellen Einstieg ohne lokale Installation.

### Zentralisierte Devcontainer-Templates (`_devcontainers/`)

Devcontainer-Konfigurationen werden **nicht** direkt in den Beispiel-Templates gepflegt,
sondern zentral in `_dev/_devcontainers/` und beim Generieren injiziert.

```
_dev/_devcontainers/
├── headless/           ← Reines Python-Image, kein VNC
│   ├── copier.yml
│   └── template/.devcontainer/
│       ├── devcontainer.json.jinja
│       └── setup.sh
├── desktop/            ← Python-Image + desktop-lite (noVNC, Port 6080)
│   ├── copier.yml
│   └── template/.devcontainer/
│       ├── devcontainer.json.jinja
│       └── setup.sh
└── cmk25/              ← Checkmk Pro 2.5 + desktop-lite + RCC (für Labs)
    ├── copier.yml
    └── template/.devcontainer/
        ├── devcontainer.json.jinja
        ├── setup.sh
        └── install_cmk_agent.sh
```

**Steuerung über `RMKS_DEVCONTAINER` in `template/.env`:**

`generate-all.sh` liest `RMKS_DEVCONTAINER` direkt aus `template/.env` und injiziert
den passenden Devcontainer-Typ. Kein separates `.devcontainer-type`-File nötig.

| `RMKS_DEVCONTAINER` | Injizierter Typ | Beschreibung |
|---|---|---|
| `desktop` | `desktop` | Python-Image + noVNC-Desktop |
| `headless` | `headless` | Python-Image, kein VNC |
| `cmk25` | `cmk25` | Checkmk Pro 2.5 + desktop-lite + RCC |
| `cmk25-split` | `cmk25-split` | Zwei Container: Checkmk Pro 2.5 (`cmk`) und überwachter Debian-Host mit systemd + Desktop (`rmk`; auch der Hostname in Checkmk) |
| nicht gesetzt / keine `.env` | — | Injektion übersprungen |

### VNC-Auflösung (`VNC_RESOLUTION`)

Für `desktop`-Container kann die Auflösung des VNC-Desktops in `.env` konfiguriert werden.
`setup.sh` liest `VNC_RESOLUTION` und setzt sie via `xrandr` in `~/.fluxbox/startup`.

```dotenv
# .env — optionaler Eintrag
VNC_RESOLUTION=1920x1080   # Standard: 1280x1024 wenn nicht gesetzt
```

Der Eintrag ist **auskommentiert** in den generierten `.env`-Dateien vorhanden — als
Hinweis für Nutzer. Die Änderung erfordert **keinen Rebuild** des Containers; `setup.sh`
läuft bei `postCreateCommand`, also einmalig nach der Erstellung.

### `setup.sh` — Was beim Container-Start passiert

Alle Typen führen `setup.sh` per `postCreateCommand` aus.

**`headless` und `desktop`** (Schritte 1–5 bzw. 1–6):

1. Lädt RCC nach `~/bin/rcc`
2. Baut das holotree-Environment (`rcc holotree vars`)
3. Legt Symlink `~/.rcc-env` → holotree-Root an (betrifft nur die Nutzung von RCC als Binary, nicht mehr für Konfigurationszwecke)
4. Ergänzt `~/.bashrc` mit `PATH` (idempotent, Marker-basiert)
5. Schreibt `.vscode/settings.json` (Python-Interpreter, RobotCode-Settings)
6. *(nur `desktop`)* Trägt `xrandr --output VNC-0 --mode <VNC_RESOLUTION>` in
   `~/.fluxbox/startup` vor `exec fluxbox` ein (idempotent)

**`cmk25`** (Schritte 1–9, auf Basis des `checkmk/check-mk-pro:2.5.0-latest`-Images):

1–6. Identisch mit `desktop`
7. Installiert den Checkmk-Agenten via `install_cmk_agent.sh vanilla`
8. Installiert Firefox via Mozilla PPA (`firefox-esr`)
9. Fügt einen `Checkmk`-Eintrag im Fluxbox-Menü hinzu und startet Fluxbox neu

### Devcontainer für ein neues Beispiel (examples/templates)

In `template/.env` eintragen:

```dotenv
RMKS_DEVCONTAINER=desktop    # → desktop-Devcontainer wird injiziert
# oder:
RMKS_DEVCONTAINER=headless   # → headless-Devcontainer wird injiziert
```

`task generate EXAMPLE=<name>` erledigt den Rest.

### Devcontainer für ein neues Lab

In `template/.env` eintragen:

```dotenv
RMKS_DEVCONTAINER=cmk25
```

Damit wird der `cmk25`-Typ injiziert.

### `cmk25-split`: Checkmk erreichbar machen und bei Bedarf starten

Codespaces leitet nur Ports weiter, die im Host-Container lauschen. `checkmk-port.service`
(nginx) lauscht dort auf 5000 und reicht an `cmk:5000` weiter. Vorher wartet die Unit, bis
Checkmk antwortet, und überspringt mit `cmk-skip-trial-gate` die Trial-Abfrage.

- **`forwardPorts` ist absichtlich leer.** Ein fest eingetragener Port ohne Listener in dem
  Moment, in dem Codespaces die Weiterleitung anlegt, bleibt dauerhaft auf 502 (gemessen für
  5000, beobachtet für 6080 ohne Checkmk-Container). Codespaces erkennt beide Ports selbst,
  sobald sie lauschen; `portsAttributes` (Label, `openBrowser` für 6080, `silent` für 5000: der Teilnehmer öffnet Checkmk selbst) greifen dann.
- **`checkmk-port-run`** wartet in `ExecStart`, nicht in `ExecStartPre`: sonst bliebe der
  Systemstart bis zum Start von Checkmk auf „starting“ hängen.
- **`cmk-skip-trial-gate`** nutzt ein internes Checkmk-Modul
  (`cmk.utils.nonfree.pro.licensing.trial_mode_selection`). Nach einem Update des
  Checkmk-Images prüfen; Fehler stehen in `journalctl -u checkmk-port`.
- **`cmk-hide-standard-services`** schreibt `.devcontainer/checkmk/final.mk` (aus
  `elabit/robotmk-bridge-plugin`) in die Site. Die Regel blendet Standard-Services des
  überwachten Hosts (Filesystem, CPU, Interface, Systemd …) bei der Discovery aus. Sie steht
  in `final.mk` statt in den Setup-Regeln, damit Teilnehmer keine fremde Regel sehen.

**Checkmk bei Bedarf** (`RMKS_CMK_ON_DEMAND=true` in `template/.env`, Copier-Variable
`cmk_on_demand`): Der Codespace startet nur den Host (`runServices: ["rmk"]`). Für Kurse,
die tagelang ohne Checkmk arbeiten: kleinere Maschine, Image-Download erst am Tag X.

- `cmk-start` (im Host) startet den `cmk`-Service per `docker compose -p <eigenes Projekt>`
  ins selbe Netzwerk. Die Compose-Datei liegt dafür als Kopie im Image
  (`/usr/local/share/lab/`). Existiert der Container schon, nutzt es `docker start`, nie
  `compose up`: ein abweichender Config-Hash würde ihn neu anlegen und die Site löschen.
- **Versionswahl:** Beim ersten Start in einem interaktiven Terminal fragt `cmk-start` zuerst
  die Minor-Version (ab 2.3), dann das Patch-Release; Default ist jeweils das neueste
  stabile Release (`X.Y.0pN`, ohne Dailies/Betas/Rebuilds). Die Listen kommen live von der
  Docker-Hub-API (`name`-Filter `X.Y.0p`, `next` mit `\u0026` dekodiert). Ab 2.5
  `checkmk/check-mk-pro`, darunter `checkmk/check-mk-cloud` (Pro gibt es erst ab 2.5, die
  Enterprise-Images sind nicht öffentlich). Die Wahl geht als `CMK_IMAGE` an Compose
  (`image: ${CMK_IMAGE:-checkmk/check-mk-pro:2.5.0-latest}`). Ohne Terminal oder ohne
  Docker Hub: Default ohne Frage. `cmk-skip-trial-gate` tut vor 2.5 nichts (kein Gate).
- **Host ins Monitoring:** `cmk-start` fragt zuletzt (Default `n`), ob der Host-Container
  automatisch aufgenommen wird; dann läuft `cmk-add-host` (auch einzeln aufrufbar,
  idempotent). REST-API: Agent-Download (`agent/actions/download/invoke?os_type=linux_deb`),
  `dpkg -i`, Host anlegen (Ordner `/`, ohne IP), `cmk-agent-ctl register --server cmk:8000`
  (Port explizit, weil Apache auf 5000 statt 443 lauscht), Activate Changes, Discovery
  `fix_all` (wiederholt, bis `checkmk_agent` im Ergebnis steht), Activate Changes
  (`If-Match: *`). Getestet auf frischen Sites mit 2.3.0p52/2.4.0p43 (Cloud) und 2.5.0p24
  (Pro), je ca. 1 min. Unterschiede: **2.5 braucht die Aktivierung vor der Discovery**
  (die Discovery läuft im automation-helper, der den Host erst nach einer Aktivierung
  kennt; sonst leeres Ergebnis). 2.4 hält ein leeres Ergebnis direkt nach der
  Registrierung eine Weile fest (daher die Wiederholung). Die Discovery für einen Host läuft
  in allen drei synchron (HTTP 200, kein Job; nur 302 heißt warten). 2.5 gibt bei
  `register` das Zertifikat aus. In der GUI
  aktiviert man in 2.3/2.4 über das gelbe Feld oben rechts, in 2.5 über **Changes** im
  Hauptmenü links (Teilnehmer-Doku: „Add the host to the monitoring“).
- `cmk-start` setzt `/var/lib/lab/checkmk-wanted`; `checkmk-resume.service` startet Checkmk
  damit nach jedem Neustart des Codespace wieder. Ein **Rebuild** löscht die Markierung,
  dann ist `cmk-start` erneut nötig.
- Teilnehmer-Doku (ASD-STE100): Abschnitt „Start Checkmk (day 4)“ in
  `_dev/_labs/rmk-mc/README.partial.md`.

**RCC-Umgebung beim Erstellen** (`RMKS_RCC_PREBUILD=true` in `template/.env`, Copier-Variable
`rcc_prebuild`): wie beim `desktop`-Typ. `onCreateCommand` ruft `lab-oncreate` auf: RCC nach
`/usr/local/bin/rcc` laden, Holotree aus der `conda.yaml` des Labs bauen, Symlink
`~/.rcc-env`. `postCreateCommand` ruft `lab-postcreate` auf: PATH in `~/.bashrc`,
`python.defaultInterpreterPath` in `<workspaceFolder>/.vscode/settings.json`.

- Die Skripte liegen im Image, nicht im Workspace: Das Lab-Root ist lokal `/workspaces`, im
  Codespace `/workspaces/<repo>`. `lab-root` sucht das Verzeichnis mit `robot.yaml`.
- Ohne die Flag bleibt RCC draußen (rmk-quickstart lehrt die Installation).
- Die Systembibliotheken für die Browser Library (libatomic1, libnss3, libnss3-tools,
  libnspr4, libgbm1, libasound2) sind immer im Image.
- rmk-mc nutzt die eigene Umgebung `_dev/_environments/rmk-mc` (handgeschriebene
  `conda.yaml`, nicht aus `versions.env`).

### Codespaces-Badge in Sub-Repos

Sub-Repos, die ein `.devcontainer/` haben, erhalten beim Sync automatisch einen
„Open in GitHub Codespaces"-Badge oben und unten in der README. Die Repo-ID wird
zur Sync-Zeit via `gh api` ermittelt (s. `.github/scripts/sync-examples.sh`).

---

## CheckMK Devcontainer (Repo-Root `.devcontainer/`)

Das Repo-Root enthält ein eigenes `.devcontainer/` — unabhängig von den Beispiel-Devcontainern.
Es startet eine vollständige **CheckMK Pro**-Instanz mit VNC-Desktop, um die Robotmk-Integration
lokal zu entwickeln und testen (z. B. Regeln konfigurieren, Scheduler beobachten).

### Image & Desktop

| Eigenschaft | Wert |
|---|---|
| Base-Image | `checkmk/check-mk-pro:2.5.0-daily` |
| Desktop | `desktop-lite`-Feature (Fluxbox + TigerVNC + noVNC) |
| noVNC Web | Port **6080** → wird auto-forwarded und im Browser geöffnet |
| VNC-Passwort | `vscode` |
| CheckMK Web UI | Port **5000** → `http://localhost:5000/cmk/` |
| Login | `cmkadmin` / `cmk` |

### Wie es funktioniert

- **`overrideCommand: false`**: Der CheckMK-Entrypoint startet OMD (inkl. Apache, Livestatus,
  Scheduler). Ohne diesen Eintrag würde VS Code den Entrypoint mit `sleep infinity` ersetzen
  — CheckMK würde nie hochfahren.
- **`CMK_PASSWORD: cmk`**: Der Entrypoint setzt beim ersten Start das `cmkadmin`-Passwort.
- **`CMK_SITE_ID: cmk`**: Setzt den Site-Namen (Standard wäre `cmk`, hier explizit).
- **`desktop-lite`-Feature**: Installiert Fluxbox + TigerVNC + noVNC über den devcontainer-
  Feature-Mechanismus — kein eigenes Image nötig.
- **`--shm-size=1g`**: Verhindert Abstürze bei GUI-Anwendungen im VNC-Desktop.

### Workflow im Container

1. **Reopen in Container** → CheckMK startet (OMD-Init dauert ~30 s)
2. Port **6080** öffnet sich automatisch im Browser → noVNC-Desktop → Passwort `vscode`
3. Port **5000** → `http://localhost:5000/cmk/` → CheckMK-Weboberfläche
4. Im Fluxbox-Desktop laufen grafische Tools (Browser, xterm) im selben Container-Kontext

### Upgraden

Nur das Image-Tag in `.devcontainer/devcontainer.json` ändern:

```json
"image": "checkmk/check-mk-pro:2.5.0p1"
```

Dann **Rebuild Container** — OMD-Init läuft beim nächsten Start erneut durch.
