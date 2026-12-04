# Image de base avec Python 3.11
FROM python:3.11-slim

# Dossier de travail
WORKDIR /app

# Installer les bibliothèques
COPY requirements.txt .
RUN pip install -r requirements.txt

# Copier le code et le modèle
COPY app.py .
COPY model/ model/

# Configurer le modèle
ENV MODEL_URI=model

# Port de l'API
EXPOSE 8000

# Démarrer l'API
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]
