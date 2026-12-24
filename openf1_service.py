import json
from urllib.request import urlopen
from urllib.parse import urlencode

def get_races(year: int):
    params = urlencode({"year": year, "session_name": "Race"})
    url = f"https://api.openf1.org/v1/sessions?{params}"

    with urlopen(url, timeout=30) as response:
        return json.load(response)