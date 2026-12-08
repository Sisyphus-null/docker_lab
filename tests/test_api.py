import os
import requests

BASE = os.environ.get("BASE_URL", "http://127.0.0.1:8001")


def test_health():
    r = requests.get(f"{BASE}/health")
    assert r.status_code == 200
    assert r.json() == {"status": "ok"}


def test_users():
    r = requests.get(f"{BASE}/users")
    assert r.status_code == 200
    assert "alice" in r.json()["users"]


def test_unknown_path_404():
    r = requests.get(f"{BASE}/nope")
    assert r.status_code == 404
