# CivicLens - SIH Hackathon Project

A Flutter mobile application for reporting civic issues using AI-powered image classification.

## 🎯 Project Overview

CivicLens is a civic issue reporting app that helps citizens report municipal problems like potholes, garbage, broken streetlights, and other civic issues to local authorities. The app uses Google's Gemini AI to automatically classify images and filter out non-civic content.

## ✨ Features

- **AI-Powered Image Classification**: Uses Gemini 2.5 Flash model to automatically identify civic issues
- **Smart Filtering**: Rejects non-civic images (selfies, food, etc.) and only accepts genuine civic problems
- **Real-time Camera**: Built-in camera functionality for capturing civic issues
- **User Authentication**: Firebase authentication system
- **Issue Tracking**: Report and track civic issues with location data
- **Community Forum**: Discuss civic issues with other users
- **User Profiles**: Manage personal profiles and civic trust scores

## 🛠️ Tech Stack

### Frontend (Flutter)
- **Framework**: Flutter
- **State Management**: Provider
- **Authentication**: Firebase Auth
- **Database**: Cloud Firestore
- **UI Framework**: FlutterFlow components

### Backend (Python FastAPI)
- **Framework**: FastAPI
- **AI Model**: Google Vertex AI (Gemini 2.5 Flash)
- **Image Storage**: Cloudinary
- **Database**: Cloud Firestore
- **Hosting**: Cloudflare Tunnel

## 🏗️ Architecture

```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   Flutter App   │───▶│   FastAPI        │───▶│   Gemini AI     │
│   (Frontend)    │    │   Backend        │    │   (Vertex AI)   │
└─────────────────┘    └──────────────────┘    └─────────────────┘
         │                       │                       │
         ▼                       ▼                       ▼
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   Firebase      │    │   Cloudinary     │    │   Cloud         │
│   (Auth & DB)   │    │   (Images)       │    │   Firestore     │
└─────────────────┘    └──────────────────┘    └─────────────────┘
```

## 📱 App Flow

1. **Image Capture**: User takes a photo using the built-in camera
2. **AI Processing**: Image is sent to Gemini AI via FastAPI backend
3. **Classification**: AI determines if it's a civic issue and classifies it
4. **Validation**: Non-civic images are rejected with error messages
5. **Issue Creation**: Valid civic issues proceed to the reporting flow
6. **Community**: Users can discuss and track issues

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (latest version)
- Python 3.8+
- Firebase project setup
- Google Cloud project with Vertex AI enabled
- Cloudinary account

### Frontend Setup
```bash
# Clone the repository
git clone https://github.com/aayushtiwari845/ScanAndGo.git
cd ScanAndGo

# Install Flutter dependencies
flutter pub get

# Run the app
flutter run
```

### Backend Setup
```bash
# Navigate to backend directory
cd backend

# Create virtual environment
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Create .env file with your credentials
cp .env.example .env
# Edit .env with your API keys and credentials

# Run the backend server
uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

### Environment Variables
Create a `.env` file in the `backend` directory:
```env
GOOGLE_CLOUD_PROJECT=your-project-id
GOOGLE_CLOUD_LOCATION=us-central1
GEMINI_MODEL_NAME=gemini-2.5-flash
CLOUDINARY_CLOUD_NAME=your-cloudinary-name
CLOUDINARY_API_KEY=your-api-key
CLOUDINARY_API_SECRET=your-api-secret
```

## 🔧 Configuration

### Firebase Setup
1. Create a Firebase project
2. Enable Authentication and Firestore
3. Add your app's configuration files:
   - `android/app/google-services.json`
   - `ios/Runner/GoogleService-Info.plist`

### Google Cloud Setup
1. Enable Vertex AI API
2. Create a service account
3. Download the service account key JSON file
4. Place it in the `backend` directory

## 📄 API Endpoints

### Backend API
- `GET /` - Health check
- `POST /suggest_category` - AI image classification
- `POST /report_issue` - Create new civic issue report

### Response Formats
**Civic Issue Detected:**
```json
{
  "category": "Pothole"
}
```

**Non-Civic Image:**
```json
{
  "error": "upload civic related issue"
}
```

## 🤖 AI Prompt Engineering

The Gemini AI model uses a sophisticated prompt to:
1. **Filter relevance**: Determine if the image shows a civic issue
2. **Classify accurately**: Categorize the type of civic problem
3. **Reject irrelevant content**: Block personal photos, food, nature, etc.

Valid civic issue categories include:
- Pothole
- Garbage Pile  
- Broken Streetlight
- Water Leak
- Damaged Sign
- Illegal Dumping
- Graffiti
- Blocked Drain
- Broken Road
- Damaged Sidewalk

## 👥 Team

This project was developed for the Smart India Hackathon (SIH) by Team CivicLens.

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Google Cloud Platform for Vertex AI
- Firebase for backend services
- Cloudinary for image storage
- Flutter team for the amazing framework
- Smart India Hackathon for the opportunity

## 📞 Support

For support or questions, please open an issue on this repository.

---

**Made with ❤️ for Smart India Hackathon 2024**