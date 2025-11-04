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
