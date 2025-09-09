# main.py

from dotenv import load_dotenv
from google.oauth2 import service_account

from datetime import datetime
import os, json

from fastapi import FastAPI, UploadFile, File, Form
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import JSONResponse

import cloudinary
import cloudinary.uploader

# --- Vertex AI (Gemini) ---
from vertexai import init as vertexai_init
from vertexai.generative_models import GenerativeModel, Part

# replace your old firestore import lines with:
import firebase_admin
from firebase_admin import credentials, firestore as fa_firestore

# add this import:
from google.cloud.firestore_v1 import GeoPoint

load_dotenv()

app = FastAPI()

# ---------------------------
# CORS (dev-friendly; tighten later)
# ---------------------------
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],     # e.g. ["https://preview.flutterflow.app"]
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# ---------------------------
# Firebase / Firestore
# ---------------------------
try:
    cred_path = os.getenv("GOOGLE_APPLICATION_CREDENTIALS", "sihhackathon-471320-7cc2c75398db.json")
    cred = credentials.Certificate(cred_path)
    firebase_admin.initialize_app(cred)
    db = fa_firestore.client()
    print("✅ Firestore connected")
except Exception as e:
    print(f"🔥 Firebase init failed: {e}")
    db = None

with open(cred_path, "r") as f:
    sa_info = json.load(f)
print("Using service account:", sa_info.get("client_email"))
print("Project:", sa_info.get("project_id"))

# ---------------------------
# Cloudinary (use env vars)
# ---------------------------
cloudinary.config(
    cloud_name=os.getenv("CLOUDINARY_CLOUD_NAME"),
    api_key=os.getenv("CLOUDINARY_API_KEY"),
    api_secret=os.getenv("CLOUDINARY_API_SECRET"),
    secure=True,
)

# ---------------------------
# Vertex AI init (on startup)
# ---------------------------
VERTEX_PROJECT = os.getenv("GOOGLE_CLOUD_PROJECT", "sihhackathon-471320")
VERTEX_LOCATION = os.getenv("GOOGLE_CLOUD_LOCATION", "us-central1")  # or your region
MODEL_NAME = os.getenv("GEMINI_MODEL_NAME", "gemini-2.5-flash")      # pick your model

@app.on_event("startup")
def _init_vertex():
    try:
        if not VERTEX_PROJECT:
            raise RuntimeError("GOOGLE_CLOUD_PROJECT not set")
        vertexai_init(project=VERTEX_PROJECT, location=VERTEX_LOCATION)
        print(f"✅ Vertex AI initialized: project={VERTEX_PROJECT}, location={VERTEX_LOCATION}")
    except Exception as e:
        print(f"🔥 Vertex AI init failed: {e}")

@app.get("/")
def health():
    return {"message": "CivicLens backend (Vertex AI) is running."}

# ---------------------------
# Suggest category (Vertex AI)
# ---------------------------
@app.post("/suggest_category")
async def suggest_category(image: UploadFile = File(...)):
    """
    Receives an image, sends it to Vertex AI Gemini, returns a concise category.
    Auth is via service account (ADC), no API key needed.
    """
    try:
        image_bytes = await image.read()
        mime = image.content_type or "image/jpeg"

        model = GenerativeModel(MODEL_NAME)

        image_part = Part.from_data(mime_type=mime, data=image_bytes)
        prompt = (
            "You are an AI assistant for CivicLens, a civic issue reporting app. Analyze this image carefully:\n\n"
            "STEP 1 - RELEVANCE CHECK:\n"
            "First, determine if this image shows a civic/municipal issue that citizens would report to local authorities. "
            "Civic issues include: potholes, broken roads, garbage/litter, broken streetlights, damaged signs, "
            "water leaks, damaged public property, illegal dumping, graffiti, blocked drains, etc.\n\n"
            "STEP 2 - CLASSIFICATION:\n"
            "If it IS a civic issue, classify it into ONE specific category using 1-2 words.\n"
            "If it is NOT a civic issue (personal photos, nature, food, people, etc.), respond with an error.\n\n"
            "RESPONSE FORMAT:\n"
            "- For civic issues: {\"category\": \"Pothole\"} or {\"category\": \"Broken Streetlight\"}\n"
            "- For non-civic images: {\"error\": \"upload civic related issue\"}\n\n"
            "Examples of VALID civic issues: Pothole, Garbage Pile, Broken Streetlight, Water Leak, Damaged Sign, "
            "Illegal Dumping, Graffiti, Blocked Drain, Broken Road, Damaged Sidewalk\n\n"
            "Be strict - only classify as civic issues if they are actual problems that local authorities should address."
        )

        # Generate with [image_part, prompt]
        resp = model.generate_content([image_part, prompt])

        response_text = (resp.text or "").strip() if hasattr(resp, "text") else ""
        if not response_text:
            return {"error": "upload civic related issue"}

        # Try to parse the JSON response from Gemini
        try:
            import json
            # Clean the response text - sometimes Gemini adds extra formatting
            clean_response = response_text.replace("```json", "").replace("```", "").strip()
            parsed_response = json.loads(clean_response)
            
            # Ensure we return the expected format
            if "category" in parsed_response:
                return {"category": parsed_response["category"]}
            elif "error" in parsed_response:
                return {"error": parsed_response["error"]}
            else:
                return {"error": "upload civic related issue"}
        except json.JSONDecodeError:
            # If JSON parsing fails, try to extract category from text
            if "civic" in response_text.lower() or "issue" in response_text.lower():
                # Try to find a category in the text
                civic_keywords = ["pothole", "garbage", "streetlight", "water leak", "sign", "road", "sidewalk", "drain", "graffiti"]
                for keyword in civic_keywords:
                    if keyword.lower() in response_text.lower():
                        return {"category": keyword.title()}
            return {"error": "upload civic related issue"}

    except Exception as e:
        print("🔥 suggest_category error:", e)
        return JSONResponse(
            {"error": "Failed to get AI suggestion.", "details": str(e)},
            status_code=500,
        )

# ---------------------------
# Report issue (Cloudinary + Firestore)
# ---------------------------
@app.post("/report_issue")
async def create_report(
    category: str = Form(...),
    latitude: float = Form(...),
    longitude: float = Form(...),
    image: UploadFile = File(...)
):
    """Saves the confirmed issue to Firestore, uploads image to Cloudinary."""
    try:
        # Upload to Cloudinary
        upload = cloudinary.uploader.upload(image.file, folder="civiclens_issues")
        image_url = upload.get("secure_url")

        now = datetime.utcnow()
        data = {
            "category": category,
            "location": GeoPoint(latitude, longitude),
            "status": "Reported",
            "imageUrl": image_url,
            "timestamp": now,
        }

        if not db:
            return JSONResponse({"error": "Database not connected"}, status_code=500)

        _, doc_ref = db.collection("issues").add(data)
        return {
            "message": "Issue reported successfully!",
            "document_id": doc_ref.id,
            "image_url": image_url,
        }

    except Exception as e:
        print("🔥 report_issue error:", e)
        return JSONResponse(
            {"error": "Failed to report issue.", "details": str(e)},
            status_code=500,
        )
