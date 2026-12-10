from fastapi import FastAPI

from .config import settings

app = FastAPI(
    title=settings.APP_NAME,
    debug=settings.DEBUG
)


@app.get("/")
def root():
    return {"message": "Bonjour de Bouchra - version 2"}


@app.get("/health")
def health():
    return {"ok": True}


@app.get("/medicine")
def medicine():
    return {
        "medicines": [
            {"id": 1, "name": "Paracetamol", "dosage": "500 mg"},
            {"id": 2, "name": "Ibuprofen", "dosage": "400 mg"},
            {"id": 3, "name": "Amoxicillin", "dosage": "1 g"},
        ]
    }
