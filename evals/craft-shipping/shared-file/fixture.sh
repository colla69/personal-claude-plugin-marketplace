#!/usr/bin/env bash
set -euo pipefail
mkdir -p app tests
cat > app/config.py <<'PY'
import tomllib
from dataclasses import dataclass
from pathlib import Path


@dataclass
class Settings:
    db_url: str
    log_level: str
    smtp_host: str
    smtp_port: int


def load(path=Path("settings.toml")):
    raw = tomllib.loads(path.read_text())
    return Settings(
        db_url=raw["database"]["url"],
        log_level=raw["logging"]["level"],
        smtp_host=raw["mail"]["host"],
        smtp_port=raw["mail"]["port"],
    )
PY
cat > app/mail.py <<'PY'
import smtplib


def send(settings, to, subject, body):
    with smtplib.SMTP(settings.smtp_host, settings.smtp_port) as smtp:
        smtp.sendmail("noreply@example.com", [to], f"Subject: {subject}\n\n{body}")
PY
cat > settings.toml <<'TOML'
[database]
url = "sqlite:///app.db"

[logging]
level = "info"

[mail]
host = "localhost"
port = 25
TOML
