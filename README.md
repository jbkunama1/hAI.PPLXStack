# hAI.PPLXStack

Perplexity CLI (`perplexity`) im Browser-Terminal (`ttyd`) - ein Docker-Stack, direkt in Portainer deploybar.

Basiert auf dem Aufbau von hAI.GHCliSSH, nur mit der [Perplexity CLI](https://github.com/perplexityai/perplexity) statt Copilot CLI.

## Voraussetzungen

- Perplexity Pro, Max oder Enterprise Account mit Zugriff auf Computer
- Docker-Netzwerk `highfishNetwork` (extern, muss existieren)
- Architektur: Linux x86_64 oder ARM64

## Ports

| Seite | Port |
|---|---|
| Host (extern) | `8844` |
| Container (ttyd intern) | `8833` |

Mapping in `docker-compose.yml`: `"8844:8833"`.

## Deploy mit Portainer

1. Stacks -> Add stack -> Repository
2. Repository URL: `https://github.com/jbkunama1/hAI.PPLXStack`, Compose path: `docker-compose.yml`
3. Environment variables setzen (siehe Tabelle)
4. Deploy

Das GHCR-Image `ghcr.io/jbkunama1/hai.pplxstack:main` wird per GitHub Action gebaut. Ist das Package privat, muss es auf public gestellt oder in Portainer eine Registry (`read:packages`-PAT) hinterlegt werden.

| Variable | Zweck | Default |
|---|---|---|
| `TTYD_USER` | Basic-Auth Benutzer | `admin` |
| `TTYD_PASSWORD` | Basic-Auth Passwort (leer = keine Auth) | leer |
| `TTYD_CMD` | Was das Terminal startet (`bash`, `sh`, `perplexity`) | `bash` |
| `PPLX_AUTO_CONNECT` | `true` startet `perplexity connect` beim Start, falls schon angemeldet | `false` |
| `PPLX_DEVICE_NAME` | Gerätename in der Perplexity-Geräteliste | `hAI.PPLXStack` |

## Erster Login (einmalig)

Die CLI nutzt den Perplexity-Account, keinen API-Key. Im Web-Terminal (`http://<host>:8844`):

```bash
perplexity login --device-auth
```

Link auf einem beliebigen Gerät mit Browser öffnen und bestätigen. Der Sign-in liegt im Volume `pplx-home` (`PPLX_HOME=/home/pplx/.pplx`) und übersteht Neustarts und Redeploys.

```bash
perplexity account status
perplexity doctor
perplexity computer exec "Fasse dieses Repository zusammen"
perplexity            # Terminal-UI
```

## Gerät verbinden (optional)

```bash
perplexity connect --name hAI.PPLXStack -C /workspace
perplexity device status
```

Danach ist der Container in der Perplexity-Geräteliste auswählbar. Mit `PPLX_AUTO_CONNECT=true` startet die Verbindung beim Containerstart automatisch.

## Sicherheit

- Port 8844 nicht ungeschützt ins Internet stellen: `TTYD_PASSWORD` setzen und/oder Reverse Proxy bzw. VPN nutzen. Das Terminal hat vollen Zugriff auf den Container.
- Sign-in-Tokens liegen als Datei im Volume `pplx-home`.
- Der Installer ist das offizielle Script `https://releases.perplexity.ai/install.sh`; die CLI ist proprietär (Perplexity ToS).

## Lizenz

MIT für die Dateien dieses Repos. Die Perplexity CLI selbst unterliegt den Perplexity Terms of Service.
