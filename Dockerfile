# Utilise une image Python légère
FROM python:3.10-slim

# Crée un dossier de travail dans le conteneur
WORKDIR /app

# Copie les dépendances
COPY requirements.txt .

# Installe les dépendances Python
RUN pip install --no-cache-dir -r requirements.txt

# Copie tout le projet dans le conteneur
COPY app/ app/
COPY data/ data/
COPY tests/ tests/

# Définit le point d'entrée : exécute le script ETL
CMD ["python", "app/etl.py"]