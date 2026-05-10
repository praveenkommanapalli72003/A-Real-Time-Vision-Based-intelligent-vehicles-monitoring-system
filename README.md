<<<<<<< HEAD
# 🚗 Intelligent Vehicle Monitoring System

A real-time AI-powered system for **vehicle detection, tracking, speed estimation, behavior analysis, and accident detection** using YOLOv8 + DeepSORT. Includes both a **Command Line Interface (CLI)** and a **Web Interface** (React + FastAPI).

---

## ✨ Features

| Feature | Description |
|---------|-------------|
| 🔍 **Vehicle Detection** | Detects cars, bikes, buses, and trucks using YOLOv8 |
| 📍 **Object Tracking** | Robust multi-object tracking with DeepSORT |
| 🏎️ **Speed Estimation** | Estimates vehicle speed based on pixel displacement and FPS |
| 🔇 **Noise Filtering** | Kalman Filter smoothing for stable trajectories |
| ⚠️ **Behavior Analysis** | Detects overspeeding, zig-zag driving, and sudden braking |
| 🎯 **Risk Prediction** | Risk scoring based on driving behavior flags |
| 💥 **Accident Detection** | Detects potential collisions between tracked vehicles |
| 🗄️ **Violations Database** | SQLite-based storage for speed violations and accidents |
| 📊 **Real-time Dashboard** | Live video feed with overlays, stats, and alerts |

---

## 📁 Project Structure

```
vehicle_speed_estimation-main/
│
├── backend/                        # FastAPI Backend
│   ├── main.py                     # FastAPI app entry point (WebSocket + REST API)
│   ├── __init__.py
│   ├── uploads/                    # Uploaded video files are stored here
│   └── modules/                    # Core AI/ML modules
│       ├── vehicle_detection.py    # YOLOv8 vehicle detection
│       ├── vehicle_tracking.py     # DeepSORT multi-object tracker
│       ├── speed_estimation.py     # Speed calculation from trajectories
│       ├── noise_filtering.py      # Kalman Filter trajectory smoothing
│       ├── behavior_analysis.py    # Driving behavior classification
│       ├── risk_prediction.py      # Risk scoring engine
│       ├── accident_detection.py   # Collision detection between vehicles
│       ├── anpr.py                 # Automatic Number Plate Recognition
│       ├── benchmarking.py         # FPS and performance monitoring
│       └── violations_db.py        # SQLite database for violations & accidents
│
├── frontend/                       # React + Vite Frontend
│   ├── index.html                  # HTML entry point
│   ├── package.json                # Node.js dependencies
│   ├── vite.config.js              # Vite configuration
│   └── src/
│       ├── main.jsx                # React entry point
│       ├── App.jsx                 # Main application component
│       ├── App.css                 # Main styles
│       ├── index.css               # Global styles
│       ├── hooks/                  # Custom React hooks
│       └── components/             # UI Components
│           ├── Header.jsx          # Navigation header
│           ├── Sidebar.jsx         # Control panel sidebar
│           ├── VideoDisplay.jsx    # Live video feed display
│           ├── SpeedLimitSelector.jsx  # Speed limit configuration
│           ├── AlertsList.jsx      # Real-time alerts display
│           ├── StatsPanel.jsx      # Statistics panel
│           ├── ViolationsDashboard.jsx  # Violations management
│           ├── AccidentsDashboard.jsx   # Accidents management
│           ├── AccidentAlert.jsx   # Accident notification popup
│           └── DangerAlert.jsx     # Danger alert popup
│
├── main.py                         # CLI entry point (standalone mode)
├── requirements.txt                # Python dependencies
├── run_project.bat                 # Windows one-click launcher
├── yolov8n.pt                      # Pre-trained YOLOv8 model weights
├── violations.db                   # SQLite database (auto-created)
└── README.md                       # This file
```

---

## ⚙️ Prerequisites

Before running the project, make sure you have the following installed:

| Software | Version | Download Link |
|----------|---------|---------------|
| **Python** | 3.8 or higher | [python.org](https://www.python.org/downloads/) |
| **Node.js** | 16 or higher | [nodejs.org](https://nodejs.org/) |
| **pip** | Latest | Comes with Python |
| **npm** | Latest | Comes with Node.js |
| **Git** | Any | [git-scm.com](https://git-scm.com/) (optional) |

> 💡 **GPU Recommended**: For real-time performance, a CUDA-compatible GPU with PyTorch GPU support is recommended. The system works on CPU but will be slower.

### Verify Installation

Open a terminal/command prompt and run:

```bash
python --version     # Should show Python 3.8+
node --version       # Should show v16+
npm --version        # Should show 8+
pip --version        # Should show pip 21+
```

---

## 🚀 Installation (Step-by-Step)

### Step 1: Clone or Download the Project

```bash
git clone <repository-url>
cd vehicle_speed_estimation-main
```

Or download and extract the ZIP file, then open a terminal in the project folder.

### Step 2: Install Python Dependencies

```bash
pip install -r requirements.txt
```

This installs: `ultralytics`, `opencv-python`, `numpy`, `torch`, `scipy`, `filterpy`, `deep-sort-realtime`, `fastapi`, `uvicorn`, `python-multipart`, `websockets`, `easyocr`

> ⏳ **Note**: First-time installation may take several minutes, especially for PyTorch and ultralytics.

### Step 3: Install Frontend Dependencies

```bash
cd frontend
npm install
cd ..
```

---

## ▶️ Running the Project

You have **three options** to run the project:

---

### Option 1: 🖱️ One-Click Launch (Windows Only)

Simply double-click the `run_project.bat` file. This will:
1. Start the Backend API server in a new terminal window
2. Start the Frontend dev server in another terminal window
3. Open the app in your browser automatically

---

### Option 2: 🌐 Web Interface (Recommended)

This gives you the full dashboard experience with video upload, real-time processing, and violation tracking.

**Open TWO separate terminal windows**, both in the project root folder:

#### Terminal 1 — Start the Backend Server

```bash
python -m uvicorn backend.main:app --reload
```

You should see:
```
[System] Loading global AI model (YOLO)...
INFO:     Uvicorn running on http://127.0.0.1:8000
INFO:     Application startup complete.
```

> ⏳ Wait until you see "Application startup complete" before proceeding.

#### Terminal 2 — Start the Frontend Server

```bash
cd frontend
npm run dev
```

You should see:
```
VITE v5.x.x  ready in XXX ms
➜  Local:   http://localhost:5173/
```

#### Open the App

Open your browser and go to: **http://localhost:5173/**

You should see the **Intelligent Vehicle Monitoring System** dashboard with a green **"Connected"** indicator in the top-right corner.

#### How to Use the Web Interface

1. **Upload a Video**: Click **"Select Video"** and choose a traffic/road video file (.mp4, .avi, etc.)
2. **Set Speed Limit**: Use the dropdown to select an area type (School Zone, City, Highway, etc.) or enter a custom speed limit
3. **Start Processing**: Click **"Start Processing"** to begin real-time analysis
4. The system will:
   - Detect and track vehicles in real-time
   - Estimate speeds and flag violations
   - Show bounding boxes with vehicle ID, type, and speed
   - Display alerts for overspeeding, dangerous driving, and accidents
5. **View Violations**: Click the **"Violations"** tab to see all recorded speed violations
6. **Stop**: Click **"Stop"** to halt video processing

---

### Option 3: 💻 Command Line Interface (CLI)

Use this for quick local processing without the web interface. Results are displayed in an OpenCV window.

```bash
python main.py --source <path-to-video>
```

**Examples:**

```bash
# Process a local video file
python main.py --source data/traffic_video.mp4

# Use a webcam (camera index 0)
python main.py --source 0

# Specify a custom YOLO model
python main.py --source data/highway.mp4 --model yolov8s.pt
```

**CLI Arguments:**

| Argument | Default | Description |
|----------|---------|-------------|
| `--source` | `data/test_video.mp4` | Path to video file or camera index (0, 1, ...) |
| `--model` | `yolov8n.pt` | Path to YOLOv8 model weights |

**Controls:**
- Press **`q`** to quit the video window

---

## 🔌 API Endpoints

The backend exposes REST API endpoints for managing violations and accidents:

### Violations

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/api/violations` | Get all violations (newest first) |
| `GET` | `/api/violations/{vehicle_id}` | Get violations for a specific vehicle |
| `POST` | `/api/violations` | Create a new violation record |
| `DELETE` | `/api/violations/{id}` | Delete a specific violation |
| `DELETE` | `/api/violations` | Delete all violations |

### Accidents

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/api/accidents` | Get all accident records |
| `DELETE` | `/api/accidents/{id}` | Delete a specific accident |
| `DELETE` | `/api/accidents` | Delete all accidents |

### File Upload

| Method | Endpoint | Description |
|--------|----------|-------------|
| `POST` | `/upload` | Upload a video file for processing |

### WebSocket

| Endpoint | Description |
|----------|-------------|
| `ws://localhost:8000/ws` | Real-time video processing stream |

> 📝 **API Docs**: Once the backend is running, visit `http://localhost:8000/docs` for interactive Swagger documentation.

---

## 🛠️ Troubleshooting

### Common Issues

| Problem | Solution |
|---------|----------|
| **`ModuleNotFoundError: No module named 'backend'`** | Make sure you're running commands from the **project root** directory, not from inside `backend/` |
| **"WebSocket Disconnected" in browser** | Ensure the backend server is running first (`python -m uvicorn backend.main:app --reload`) |
| **Video upload fails** | Check that the `backend/uploads/` directory exists. It should be created automatically |
| **YOLO model not found** | Ensure `yolov8n.pt` is in the project root. It will be auto-downloaded on first run if missing |
| **Slow performance / Low FPS** | Install PyTorch with CUDA support for GPU acceleration. See [PyTorch Install](https://pytorch.org/get-started/locally/) |
| **`npm run dev` fails** | Run `npm install` in the `frontend/` folder first |
| **Port 8000 already in use** | Kill the existing process or use `--port 8001` flag with uvicorn |
| **Port 5173 already in use** | Kill the existing process or change the port in `frontend/vite.config.js` |
| **Frontend shows blank page** | Open browser DevTools (F12) → Console tab to check for errors |
| **`pip install` fails for torch** | Visit [pytorch.org](https://pytorch.org/get-started/locally/) and install the correct version for your OS/GPU |

### Checking if Servers are Running

```bash
# Check if backend is running
curl http://localhost:8000/docs

# Check if frontend is running
curl http://localhost:5173
```

---

## 🧪 Testing

Run the mock test script:

```bash
python test_mock.py
```

---

## 📝 Technology Stack

| Layer | Technology |
|-------|-----------|
| **AI/ML** | YOLOv8 (Ultralytics), DeepSORT, Kalman Filter |
| **Backend** | Python, FastAPI, Uvicorn, WebSockets |
| **Frontend** | React 18, Vite 5, Vanilla CSS |
| **Database** | SQLite (via violations_db.py) |
| **Computer Vision** | OpenCV, NumPy, SciPy |
| **OCR** | EasyOCR (for license plate recognition) |

---

## 📄 License

This project is for educational and research purposes.
=======
# A-Real-Time-Vision-Based-intelligent-vehicles-monitoring-system
AI-powered real-time vehicle monitoring system using YOLOv9c, DeepSORT, Kalman Filter, and FastAPI for vehicle detection, tracking, speed estimation, and driving behavior analysis
>>>>>>> 234564105c9830e17c43fc365501741e5fd1e5cf
