from fastapi import FastAPI
import uvicorn

app = FastAPI()

@app.get("/")
def root() -> dict[str,str]:
    return {
        "msg" : "hello world"
    }

if __name__ == "__main__":
    uvicorn.run(app,port=8080,host="0.0.0.0")