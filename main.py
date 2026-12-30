from openf1_service import get_races, get_drivers, get_laps, get_telemetry, format_telemetry, add_distance, get_meeting_sessions, get_calendar
from fastapi import FastAPI, HTTPException
from urllib.error import HTTPError, URLError
from dashboard_models import DashboardPreferences
from dashboard_store import load_dashboard, save_dashboard
from news_services import get_news

def fetch_with_errors(function, *args):
    try:
        return function(*args)

    except HTTPError as error:
        if error.code == 404:
            raise HTTPException(404, "Data not found") from error

        raise HTTPException(502, "OpenF1 API gave an error") from error

    except (URLError, TimeoutError) as error:
        raise HTTPException(503, "OpenF1 is not reachable") from error

app = FastAPI()

@app.get("/health")
def health():
    return {"status" : "ok"}

@app.get("/races/{year}")
def races(year: int):
    return get_races(year)

@app.get("/sessions/{session_key}/drivers")
def drivers(session_key: int):
    return fetch_with_errors(get_drivers, session_key)

@app.get("/sessions/{session_key}/laps")
def laps(session_key: int, driver_number: int):
    return fetch_with_errors(get_laps, session_key, driver_number)

@app.get("/sessions/{session_key}/drivers/{driver_number}/laps/{lap_number}/telemetry")
def telemetry(session_key: int, driver_number: int, lap_number: int):
    data = fetch_with_errors(get_telemetry, session_key, driver_number, lap_number)

    if data is None:
        raise HTTPException(status_code=404, detail="Lap data not found")

    return format_telemetry(data)

@app.get("/sessions/{session_key}/compare")
def compare(
    session_key: int,
    driver_a: int,
    lap_a: int,
    driver_b: int,
    lap_b: int
):
    data_a = get_telemetry(session_key, driver_a, lap_a)
    data_b = get_telemetry(session_key, driver_b, lap_b)

    if data_a is None or data_b is None:
        raise HTTPException(status_code=404, detail="Lap data not found")

    return {
        "driver_a": {
            "driver_number": driver_a,
            "lap_number": lap_a,
            "samples": add_distance(format_telemetry(data_a))
        },
        "driver_b": {
            "driver_number": driver_b,
            "lap_number": lap_b,
            "samples": add_distance(format_telemetry(data_b))
        }
    }

@app.get("/meetings/{meeting_key}/sessions")
def meeting_sessions(meeting_key: int):
    return fetch_with_errors(get_meeting_sessions, meeting_key)

@app.get("/calendar/{year}")
def calendar(year: int):
    return fetch_with_errors(get_calendar, year)

@app.get("/dashboard")
def get_dashboard():
    return load_dashboard

@app.put("/dashboard")
def update_dashboard(preferences: DashboardPreferences):
    return save_dashboard(preferences)

@app.get("/news")
def news():
    return get_news()

