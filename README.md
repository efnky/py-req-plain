# py-req-plain

`requirements.txt` with a **non-framework** dependency (`requests`) — no
fastapi/django/flask string to sniff.

## Expected on deploy
**Language=Python, Framework=generic Python** (sniff finds no known framework).
Observe the fallbacks: which **port** is assumed (no framework port regex) and
which **resource** is recommended for generic Python. Served via the committed
`Procfile` (`python main.py`, a stdlib `http.server`).

## Run
```bash
python -m venv .venv && . .venv/bin/activate
pip install -r requirements.txt
python main.py
```
