import json
from urllib.request import urlopen
from urllib.parse import urlencode
from urllib.error import HTTPError
from datetime import datetime, timedelta
from functools import lru_cache

def get_races(year: int):
    params = urlencode({"year": year, "session_name": "Race"})
    url = f"https://api.openf1.org/v1/sessions?{params}"

    with urlopen(url, timeout=30) as response:
        return json.load(response)

def get_drivers(session_key: int):
    params = urlencode({"session_key": session_key})
    url = f"https://api.openf1.org/v1/drivers?{params}"

    with urlopen(url, timeout=30) as response:
        return json.load(response)


def get_laps(session_key: int, driver_number: int):
    params = urlencode({
        "session_key": session_key,
        "driver_number": driver_number
    })
    url = f"https://api.openf1.org/v1/laps?{params}"

    try:
        with urlopen(url, timeout=30) as response:
            return json.load(response)
    except HTTPError as error:
        if error.code == 404:
            return []
        raise

    with urlopen(url, timeout=30) as response:
        return json.load(response)

@lru_cache(maxsize=48)
def get_telemetry(session_key: int, driver_number: int, lap_number: int):
    laps = get_laps(session_key, driver_number)

    lap = next(
        (lap for lap in laps if lap["lap_number"] == lap_number),
        None
    )

    if not lap or not lap.get("date_start") or not lap.get("lap_duration"):
        return None

    start = datetime.fromisoformat(lap["date_start"])
    end = start + timedelta(seconds=lap["lap_duration"])

    params = urlencode({
        "session_key": session_key,
        "driver_number": driver_number,
        "date>": start.isoformat(),
        "date<": end.isoformat()
    })

    url = f"https://api.openf1.org/v1/car_data?{params}"

    with urlopen(url, timeout=30) as response:
        return json.load(response)

def format_telemetry(samples):
    if not samples:
        return[]

    samples = sorted(samples, key=lambda sample: sample["date"])
    start = datetime.fromisoformat(samples[0]["date"])

    formatted = []

    for sample in samples:
        timestamp = datetime.fromisoformat(sample["date"])
        seconds = (timestamp - start).total_seconds()

        formatted.append({
            "seconds": round(seconds, 3),
            "speed": sample["speed"],
            "throttle": sample["throttle"],
            "brake": sample["brake"],
            "rpm": sample["rpm"],
            "gear": sample["n_gear"]
        })

    return formatted

def add_distance(samples):
    distance = 0.0

    for i, sample in enumerate(samples):
        if i > 0:
            previous = samples[i-1]
            time_change = sample["seconds"] - previous["seconds"]
            average_speed = (sample["speed"] + previous["speed"]) / 2

            distance += (average_speed / 3.6) * time_change

        sample["distance_m"] = round(distance, 2)

    return samples

def get_meeting_sessions(meeting_key: int):
    params = urlencode({"meeting_key": meeting_key})
    url = f"https://api.openf1.org/v1/sessions?{params}"

    with urlopen(url, timeout=30) as response:
        return json.load(response)

def get_calendar(year: int):
    params = urlencode({"year": year})
    url = f"https://api.openf1.org/v1/meetings?{params}"

    with urlopen(url,timeout=30) as response:
        meetings = json.load(response)

    return [
        {
            "meeting_key": meeting["meeting_key"],
            "meeting_name": meeting["meeting_name"],
            "country_name": meeting["country_name"],
            "date_start": meeting["date_start"]
        }
        for meeting in meetings
        if not meeting.get("is cancelled", False)

    ]

def get_meeting_sessions(meeting_key:int):
    params = urlencode({"meeting_key": meeting_key})
    url = f"https://api.openf1.org/v1/sessions?{params}"

    with urlopen(url, timeout=30) as response:
        return json.load(response)

    return [
        {
            "session_key": session["session_key"],
            "session_name": session["session_name"],
            "session_type": session["session_type"],
            "date_start": session["date_start"],
            "date_end": session["date_end"]
        }
        for session in sessions
    ]

