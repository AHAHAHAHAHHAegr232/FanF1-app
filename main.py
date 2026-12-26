from openf1_service import get_races, get_drivers, get_laps, get_telemetry, format_telemetry, add_distance, get_meeting_sessions, get_calendar
from fastapi import FastAPI, HTTPException

app = FastAPI()


@app.get("/health")
def health():
    return {"status" : "ok"}

@app.get("/races/{year}")
def races(year: int):
    return get_races(year)

@app.get("/sessions/{session_key}/drivers")
def drivers(session_key: int):
    return get_drivers(session_key)

@app.get("/sessions/{session_key}/laps")
def laps(session_key: int, driver_number: int):
    return get_laps(session_key, driver_number)

@app.get("/sessions/{session_key}/drivers/{driver_number}/laps/{lap_number}/telemetry")
def telemetry(session_key: int, driver_number: int, lap_number: int):
    data = get_telemetry(session_key, driver_number, lap_number)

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
    return get_meeting_sessions(meeting_key)

@app.get("/calendar/{year}")
def calendar(year: int):
    return get_calendar(year)