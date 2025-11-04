"""
FastAPI server that loads pipeline.joblib and provides a /predict endpoint.

POST /predict
json body: {"text": "some string"}
returns: {"prediction": 1, "label": "positive", "prob": 0.87}
"""
from __future__ import annotations
from typing import Dict
import joblib
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
import numpy as np
import os

PIPELINE_PATH = "pipeline.joblib"
LABEL_MAP = {0: "negative", 1: "positive"}

app = FastAPI(title="Sentiment API")

class TextIn(BaseModel):
    text: str

@app.on_event("startup")
def loadPipeline():
    if not os.path.exists(PIPELINE_PATH):
        raise RuntimeError(f"Pipeline not found. Run train_sentiment.py to create '{PIPELINE_PATH}'.")
    global pipeline
    pipeline = joblib.load(PIPELINE_PATH)

@app.post("/predict")
def predict(payload: TextIn) -> Dict:
    text = payload.text
    if not text:
        raise HTTPException(status_code=400, detail="Empty text")
    try:
        probs = pipeline.predict_proba([text])[0]
        pred = int(pipeline.predict([text])[0])
        prob = float(probs[pred])
        return {"prediction": pred, "label": LABEL_MAP.get(pred, str(pred)), "prob": prob}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
