from flask import Flask

# Create Flask application
app = Flask(__name__)

# Hello World route
@app.route("/")
def hello_world():
    return "Hello World! DevOps Final Project"

# Run application
if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=False)
