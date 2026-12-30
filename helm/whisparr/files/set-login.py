import json
import os
import sys
import time
import urllib.error
import urllib.request
import xml.etree.ElementTree as ElementTree

WHISPARR_URL = os.environ["WHISPARR_URL"]
CONFIG_FILE = os.environ["CONFIG_FILE"]


def whisparr_is_ready():
    try:
        with urllib.request.urlopen(f"{WHISPARR_URL}/ping", timeout=10):
            return True
    except OSError:
        return False


def call_host_config(method, api_key, body=None):
    request = urllib.request.Request(
        f"{WHISPARR_URL}/api/v3/config/host",
        method=method,
        headers={"X-Api-Key": api_key, "Content-Type": "application/json"},
        data=None if body is None else json.dumps(body).encode(),
    )
    try:
        with urllib.request.urlopen(request, timeout=60) as response:
            return response.read()
    except urllib.error.HTTPError as error:
        sys.exit(f"{method} /api/v3/config/host: {error.code}")


while not whisparr_is_ready():
    time.sleep(5)

api_key = ElementTree.parse(CONFIG_FILE).findtext("ApiKey")
if not api_key:
    sys.exit(f"{CONFIG_FILE} has no ApiKey")

login = {
    "authenticationMethod": "forms",
    "authenticationRequired": "enabled",
    "username": os.environ["WHISPARR_USERNAME"],
    "password": os.environ["WHISPARR_PASSWORD"],
    "passwordConfirmation": os.environ["WHISPARR_PASSWORD"],
}
host_config = json.loads(call_host_config("GET", api_key))
missing_fields = login.keys() - host_config.keys()
if missing_fields:
    sys.exit(f"GET /api/v3/config/host has no {', '.join(sorted(missing_fields))}")

call_host_config("PUT", api_key, host_config | login)
print("PUT /api/v3/config/host: login set")
