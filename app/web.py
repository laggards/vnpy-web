from fastapi import FastAPI
from app.engine import cta_engine

app = FastAPI()


@app.get("/strategies")
def list_strategies():
    return cta_engine.get_all_strategy_names()


@app.post("/strategy/{name}/start")
def start_strategy(name: str):
    cta_engine.init_strategy(name)
    cta_engine.start_strategy(name)
    return {"ok": True}


@app.post("/strategy/{name}/stop")
def stop_strategy(name: str):
    cta_engine.stop_strategy(name)
    return {"ok": True}
