FROM tensorflow/tensorflow:latest
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
ENV MPLBACKEND=Agg
CMD ["python", "main.py"]
