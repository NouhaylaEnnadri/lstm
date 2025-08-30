# microsoft-lstm-stock-forecast

Simple LSTM model to forecast **Microsoft (MSFT)** daily **close** price using a 60-day window. Includes quick EDA and a predictions plot.

## Files

* `main.py` – EDA → windowing → LSTM → predictions → plots
* `MicrosoftStock.csv` – input data (date, open, high, low, close, volume)
* `requirements.txt` – pandas, numpy, matplotlib, seaborn, scikit-learn
* `Dockerfile` – runs with TensorFlow preinstalled

## Run (Docker – recommended)

```bash
docker build -t msft-lstm .
docker run --rm -it -v "$PWD:/app" msft-lstm
```

## Run (local)

```bash
python -m venv .venv
source .venv/bin/activate       
pip install --upgrade pip
pip install tensorflow-cpu -r requirements.txt
python main.py
```

## Data format

CSV columns: `date, open, high, low, close, volume` (daily). Script converts `date` to datetime and models `close`.
