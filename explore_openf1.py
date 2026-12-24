import json
from urllib.request import urlopen

url = "https://api.openf1.org/v1/sessions?year=2024&session_name=Race"

with urlopen(url, timeout=20) as response:
    sessions = json.load(response)

for session in sessions:
    print(session["session_name"], "-", session["location"])