from flask import Flask

app = Flask(__name__)

@app.route("/")
def hello():
    return "Hello, World! This is my first CI/CD project 🚀"

if __name__ == "__main__":
    # Run app on 0.0.0.0 so it's accessible in Docker
    app.run(host="0.0.0.0", port=5001)
