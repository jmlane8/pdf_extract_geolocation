FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /workspace

# System deps for geopandas / shapely / etc.
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      build-essential \
      gdal-bin \
      libgdal-dev \
      libgeos-dev \
      libproj-dev \
      proj-data \
      proj-bin \
      curl \
    && rm -rf /var/lib/apt/lists/*

# Install python deps
COPY requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir -r /tmp/requirements.txt

# spaCy model (small English)
RUN python -m spacy download en_core_web_sm

EXPOSE 8888

CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--NotebookApp.token="]

