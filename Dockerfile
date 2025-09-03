# 1. Use official Python image as base
FROM python:3.11-slim

# 2. Set working directory inside container
WORKDIR /app

# 3. Copy dependency file first (for caching)
COPY requirements.txt .

# 4. Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copy application code
COPY . .

# 6. Expose port 5001 (Flask default)
EXPOSE 5001

# 7. Command to run the app
CMD ["python", "app.py"]
