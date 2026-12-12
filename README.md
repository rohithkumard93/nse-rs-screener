# NSE RS Screener

A quantitative web application that screens all NSE stocks based on the **Relative Strength vs NIFTY** indicator and detects zero-line crossovers — replicating the Pine Script indicator by bharatTrader.

## 📊 What It Does

- Calculates RS for 150+ NSE stocks vs NIFTY (`^NSEI`)
- Detects **bullish crossovers** (RS crosses from below 0 to above 0) → stock outperforming NIFTY
- Detects **bearish crossovers** (RS crosses from above 0 to below 0) → stock underperforming NIFTY
- Shows RS sparklines, MA trend, and price confirmation in a live dashboard
- Full RS chart with zero-line annotation for selected stocks

## 🏗️ Project Structure

```
nse-rs-screener/
├── app.py            ← Flask backend API (port 5000)
├── rs_indicator.py   ← RS calculation + crossover detection (Pine Script port)
├── nse_stocks.py     ← NSE stock universe (~150 stocks)
├── index.html        ← Web UI (single-file, no build step)
├── start_server.bat  ← One-click Windows launcher
├── requirements.txt  ← Python dependencies
└── cache/            ← Auto-created: OHLCV cache (refreshed every 4 hrs)
```

## 🚀 Quick Start

### 1. Install dependencies
```bash
pip install flask flask-cors yfinance pandas numpy
```

### 2. Start the backend
```bash
python app.py
# OR double-click start_server.bat
```

### 3. Open the UI
Open `index.html` in your browser (or navigate to it via File Explorer).

## 🔍 RS Formula (Pine Script Port)

```
RS = (stock_close / stock_close[length]) / (nifty_close / nifty_close[length]) - 1
```

- **Period**: 123 bars (default, configurable)
- **Bullish**: RS crosses 0 from below → stock gaining strength vs NIFTY
- **Bearish**: RS crosses 0 from above → stock losing strength vs NIFTY

## ⚙️ Configuration

| Setting | Default | Description |
|---------|---------|-------------|
| RS Period | 123 | Lookback bars for RS calculation |
| MA Period | 50 | SMA period for RS smoothing |
| Crossover Bars | 3 | How many recent bars to check for crossover |
| Data Period | 2y | Historical data fetch window |

## 📡 API Endpoints

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/scan/start` | POST | Start background scan |
| `/api/scan/progress` | GET | Poll scan progress |
| `/api/scan/results` | GET | Get screened results |
| `/api/stock/<symbol>` | GET | Get single stock RS detail |
| `/api/health` | GET | Health check |

## 📝 Notes

- Data is fetched from Yahoo Finance (`yfinance`) — free, no API key needed
- Results are cached locally for 4 hours to avoid repeated downloads
- The scanner runs in a background thread — UI remains responsive
- All calculations match the original Pine Script indicator logic