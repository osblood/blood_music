# Local models

**Blood Music calls two services on the same computer over HTTP: oMLX for the text, and ACE Music V1 Flash for the sound.**

## Endpoints

| Local Service | Default Address | Endpoints Used |
|---|---|---|
| **oMLX (Qwen4 Songwriter)** | `http://127.0.0.1:8000` | `GET /v1/models`, `POST /v1/chat/completions` (`enable_thinking: false`, defaults to `Qwen4-35B-A3B-oQ6e-mtp`) |
| **ACE Music V1 Flash (MLX)** | `http://127.0.0.1:23765` | `GET /api/info`, `GET /api/sessions`, `POST /api/sessions`, `GET /api/sessions/{id}/events`, `GET /api/sessions/{id}/wav`, `GET /api/sessions/{id}/flac`, `POST /api/sessions/{id}/stop` |

## Make targets

```bash
make models      # install ~/hero/bin/acemusic, MLX Python venv, and download 10.12 GiB weights to ~/hero/var/blood_music/models
make mlx-start   # start the resident Apple MLX engine on http://127.0.0.1:23765
make mlx-status  # inspect live readiness, precision, and GPU device JSON
make mlx-stop    # stop the resident Apple MLX engine and release unified memory
```
