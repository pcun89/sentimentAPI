# Sentiment API — Python ML + TypeScript Client

Project:
- Train a TF-IDF + LogisticRegression sentiment classifier in Python.
- Serve predictions via FastAPI (`python/app.py`).
- TypeScript Express client (`typescript-client/`) calls the Python API and exposes a small endpoint.

Requirements:
- Python 3.9+
- Node.js 16+

Quick steps:

1. Train model (Python)
```bash
cd python
python -m venv .venv
source .venv/bin/activate    # macOS/Linux
.venv\Scripts\activate       # Windows
pip install -r requirements.txt
python train_sentiment.py    # saves pipeline.joblib
Start Python API

bash
Copy code
# still inside python venv
uvicorn app:app --reload --host 127.0.0.1 --port 8000
# API endpoints:
# POST http://127.0.0.1:8000/predict  (body: {"text": "I loved the movie"})
Start TypeScript client

bash
Copy code
cd ../typescript-client
npm install
npm run build
npm start
# GET http://localhost:3000/predict?text=I%20loved%20it