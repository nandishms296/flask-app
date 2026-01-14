from flask import Flask

app = Flask(__name__)

@app.route("/")
def home():
    return {"message": "Flask app running successfully on port 3000 🚀"}

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=3000, debug=True)
