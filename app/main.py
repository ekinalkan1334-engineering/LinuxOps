from platform import python_version

from fastapi import FastAPI

app = FastAPI(
    title="LinuxOps API",
    description="LinuxOps Sprint 3 application deployment project",
    version="1.0.0",
)


@app.get("/health")
def health():
    return {"status": "ok"}


@app.get("/info")
def info():
    return {
        "app": "LinuxOps API",
        "version": "1.0.0",
        "python_version": python_version(),
    }
