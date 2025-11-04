/**
 * Simple TypeScript Express client that forwards prediction requests to the Python API.
 *
 * Start python API first (uvicorn app:app --reload --port 8000)
 * Then run: npm run build && npm start
 *
 * GET /predict?text=...
 * returns JSON from Python API.
 */
import express, { Request, Response } from "express";
import axios from "axios";

const app = express();
const port = process.env.PORT || 3000;
const PY_API = process.env.PY_API || "http://127.0.0.1:8000";

app.get("/", (_req: Request, res: Response) => {
    res.send("Sentiment TS client — use /predict?text=your+text");
});

app.get("/predict", async (req: Request, res: Response) => {
    const text = (req.query.text || "").toString();
    if (!text) {
        res.status(400).json({ error: "Missing text query param" });
        return;
    }
    try {
        const resp = await axios.post(`${PY_API}/predict`, { text });
        res.json({ source: "python-api", result: resp.data });
    } catch (err: any) {
        console.error("Error calling Python API:", err?.message || err);
        res.status(500).json({ error: err?.message || String(err) });
    }
});

app.listen(port, () => {
    console.log(`TS client listening at http://localhost:${port}`);
});
