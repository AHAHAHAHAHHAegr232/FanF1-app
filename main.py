from openf1_service import get_races
from fastapi import FastAPI

app = FastAPI()


@app.get("/health")
def health():
    return {"status" : "ok"}

@app.get("/races/{year}")
def races(year: int):
    return get_races(year)