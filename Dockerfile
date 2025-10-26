# Use official Python image (lightweight)
FROM python:3.12-slim

# Set working directory inside container
WORKDIR /app

# Copy requirements file first (for caching)
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application code
COPY . .

# Expose port (change if your app uses another)
EXPOSE 5000

# Command to run the application
# Replace app.py with your main file
CMD ["python", "app.py"]
