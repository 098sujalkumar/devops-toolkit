from fastapi import FastAPI

app = FastAPI(title="DevOps Toolkit", version="1.0.0")


@app.get("/health")
def health():
    return {"status": "healthy"}


@app.get("/")
def root():
    return {"message": "DevOps Toolkit API", "version": "1.0.0"}
