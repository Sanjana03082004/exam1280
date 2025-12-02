from python:3.11-slim
workdir /app
copy requirements.txt .requirements.txt
run pip install -r requirements.txt
copy . . .
cmd ["python", "app.py"]
expose 5050