
# 🚗 Smart Parking System – Real-Time Parking Slot Detection

A smart parking application that uses **Python, Flask, and OpenCV** to detect parking slot occupancy from video feeds and visually identify available and occupied parking spaces.

The system provides a simple web interface where users can select their vehicle type and parking location. The selected location can then display a video feed with parking slots marked according to their detected occupancy status.

---

## 🌟 Project Overview

Finding an available parking space can be time-consuming, especially in crowded parking areas.

The **Smart Parking System** aims to simplify this process by combining a web-based interface with computer vision-based parking slot detection.

The application processes video footage from different parking locations, examines predefined parking regions, and classifies each slot as:

- **Occupied** – The parking slot is detected as occupied.
- **Empty** – The parking slot is detected as available.
- **Unknown** – The parking region cannot be processed.

Detected parking slots are displayed with coloured rectangular boundaries and status labels over the video feed.

---

## 🎯 Project Objectives

- Develop an interactive parking assistance interface.
- Allow users to select their vehicle type.
- Provide multiple parking location options.
- Detect occupied and empty parking slots using OpenCV.
- Process video footage and display detection results.
- Visually distinguish parking slot availability.
- Integrate a frontend website with a Python Flask backend.

---

## ✨ Key Features

### 1. Vehicle Type Selection

Users can select their vehicle category before choosing a parking location.

Available options:

| Vehicle | Description |
|---|---|
| 🏍 Bike | Two-wheeler parking |
| 🛵 Scooty | Scooter parking |
| 🚗 Car | Four-wheeler parking |

The frontend uses buttons with `data-type` attributes to identify the selected vehicle.

### 2. Multiple Parking Locations

The application provides five parking location options:

| Location | Description |
|---|---|
| Basement | Basement parking area |
| NUV School Ground | School ground parking |
| Viklang Parking | Designated parking area |
| Amphitheatre | Amphitheatre parking area |
| Slope | Slope parking area |

Each location is associated with a separate video file and JSON file containing predefined parking slot coordinates.

### 3. Computer Vision-Based Parking Detection

The backend uses **OpenCV** to analyse individual parking slots within video frames.

Each parking slot is represented by a rectangular region of interest (ROI), defined through coordinates stored in a JSON file.

The detection process includes:

1. Extracting the parking slot coordinates.
2. Cropping the corresponding region from the video frame.
3. Converting the cropped image into grayscale.
4. Applying Gaussian Blur.
5. Applying Otsu's thresholding technique.
6. Calculating the ratio of non-zero pixels.
7. Classifying the parking slot as occupied or empty.

### 4. Parking Slot Status Classification

The application calculates the ratio of non-zero pixels after thresholding.

The classification logic is:

```python
filled_ratio = non_zero / total

return "occupied" if filled_ratio > 0.3 else "empty"
```

| Condition | Detected Status |
|---|---|
| Filled ratio greater than 0.3 | Occupied |
| Filled ratio less than or equal to 0.3 | Empty |
| Invalid or empty ROI | Unknown |

### 5. Visual Parking Slot Indicators

The detected status is displayed directly on the video frame.

| Status | Colour | Meaning |
|---|---|---|
| Occupied | 🔴 Red | Parking slot is occupied |
| Empty | 🟢 Green | Parking slot is available |
| Unknown | Not explicitly assigned | Detection could not be performed |

The backend uses OpenCV's rectangle and text-drawing functions to display the results.

### 6. Live Video Feed Integration

The Flask backend exposes a video streaming endpoint for each parking location.

```text
/video/<location>
```

For example:

```text
/video/Basement
/video/Slope
```

The backend processes video frames and streams them to the frontend using:

`multipart/x-mixed-replace`

The HTML frontend contains an image element with the ID `parkingVideo`, intended to display the video feed.

---

## 🖥️ Website Structure

The frontend is divided into the following sections:

| Section | Purpose |
|---|---|
| Location Header | Displays the parking area location and application heading. |
| Vehicle Type | Allows selection of bike, scooty, or car. |
| Available Locations | Displays five parking location options. |
| Video Display | Provides an area for displaying the parking detection feed. |

The video section is initially hidden using the `hidden` CSS class and is intended to appear when a parking location is selected.

---

## 🧠 Computer Vision Workflow

The core detection functionality is implemented using the `check_slot_status()` function.

### Step 1: Extract Parking Slot Coordinates

Each parking slot contains four coordinate values:

- `x` – Horizontal starting position.
- `y` – Vertical starting position.
- `w` – Width of the parking region.
- `h` – Height of the parking region.

These coordinates are loaded from the corresponding JSON file.

### Step 2: Extract Region of Interest

The selected parking region is cropped from the video frame.

```python
roi = frame[y:y+h, x:x+w]
```

### Step 3: Convert to Grayscale

The cropped region is converted into grayscale to simplify image processing.

```python
gray = cv2.cvtColor(roi, cv2.COLOR_BGR2GRAY)
```

### Step 4: Apply Gaussian Blur

Gaussian Blur reduces noise and smooths the image.

```python
blur = cv2.GaussianBlur(gray, (5, 5), 3)
```

### Step 5: Apply Otsu's Thresholding

Otsu's thresholding automatically determines a threshold value to separate pixel intensities.

```python
_, th = cv2.threshold(
    blur,
    0,
    255,
    cv2.THRESH_BINARY + cv2.THRESH_OTSU
)
```

### Step 6: Calculate Occupancy Ratio

The system calculates the proportion of non-zero pixels in the thresholded region.

```python
non_zero = cv2.countNonZero(th)
total = th.size

filled_ratio = non_zero / total
```

### Step 7: Classify the Parking Slot

The occupancy ratio is compared against the threshold of `0.3`.

The parking slot is then classified as occupied or empty.

### Step 8: Display the Result

A coloured rectangle and text label are drawn around each parking slot.

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| HTML5 | Frontend structure |
| CSS3 | Website styling and layout |
| JavaScript | Frontend interactions and video selection |
| Python | Backend programming |
| Flask | Backend server and video streaming |
| OpenCV | Image processing and parking slot detection |
| NumPy | Image and numerical processing used by OpenCV |
| JSON | Storage of parking slot coordinates |

---

## 📁 Project Structure

The following is a suggested organization based on the files referenced in the supplied code:

```text
Smart-Parking/
│
├── frontend/
│   ├── index.html
│   ├── style.css
│   └── script.js
│
├── backend/
│   ├── app.py
│   │
│   ├── videos/
│   │   ├── location1.mp4
│   │   ├── location2.mp4
│   │   ├── location3.mp4
│   │   ├── location4.mp4
│   │   └── location5.mp4
│   │
│   └── slots/
│       ├── location1.json
│       ├── location2.json
│       ├── location3.json
│       ├── location4.json
│       └── location5.json
│
├── requirements.txt
└── README.md
```

*Note: This is a suggested folder structure. Your actual project may use a different arrangement.*

---

## ⚙️ Installation and Setup

### Step 1: Clone the Repository

```bash
git clone YOUR_REPOSITORY_URL
```

### Step 2: Navigate to the Project Folder

```bash
cd Smart-Parking
```

### Step 3: Install Dependencies

Install the required Python libraries:

```bash
pip install flask opencv-python numpy
```

Alternatively, create a `requirements.txt` file:

```text
Flask
opencv-python
numpy
```

Install the dependencies using:

```bash
pip install -r requirements.txt
```

### Step 4: Configure Video and JSON Paths

The backend requires:

- Five parking video files.
- Five corresponding JSON files containing parking slot coordinates.

Update the file paths inside the `locations` dictionary in `app.py` according to your project directory.

Avoid using machine-specific absolute paths when sharing the project. Relative paths are recommended for portability.

### Step 5: Run the Flask Backend

```bash
python app.py
```

The Flask application runs on:

```text
http://127.0.0.1:5000
```

The server is configured to run on port `5000`.

### Step 6: Open the Frontend

Open `index.html` in a browser or serve the frontend through a local development server.

Ensure that the frontend JavaScript connects to the correct Flask backend URL.

---

## 🔄 Application Workflow

1. The user opens the Smart Parking website.
2. The user selects a vehicle type.
3. The user chooses one of the five available parking locations.
4. The frontend requests the corresponding video stream from the Flask backend.
5. Flask loads the selected video and its parking slot coordinate data.
6. OpenCV processes the video frame by frame.
7. Each predefined parking region is analysed.
8. The system classifies each parking slot as occupied, empty, or unknown.
9. Coloured rectangles and labels are added to the video frame.
10. The processed frames are streamed to the frontend.

---

## 📌 Applications

This project can be useful for:

- School and university parking areas.
- Office parking facilities.
- Shopping complexes.
- Residential parking areas.
- Computer vision demonstrations.
- Smart city and intelligent transportation experiments.

---

## ⚠️ Important Notes and Limitations

- The system uses predefined parking slot coordinates from JSON files.
- Detection is based on image thresholding and a fixed occupancy ratio of `0.3`.
- Detection accuracy may vary depending on lighting, shadows, camera angles, and video quality.
- The current implementation processes prerecorded video files rather than establishing a direct CCTV or IP-camera connection.
- The HTML includes vehicle selection, but the supplied Flask backend does not use the selected vehicle type to filter parking spaces.
- The frontend's `script.js` and `style.css` were not provided, so the exact selection logic and visual styling cannot be verified.
- The Flask backend uses local video and JSON file paths that must be updated before deployment.
- The current backend runs with `debug=True`; this should be disabled in production.

---

## 🚀 Future Enhancements

Potential improvements include:

- Integrating live CCTV or IP camera feeds.
- Improving occupancy detection using deep learning or object detection models.
- Displaying the total number of available and occupied slots.
- Filtering parking spaces based on vehicle type.
- Adding a parking reservation system.
- Displaying parking locations on an interactive map.
- Providing estimated parking availability.
- Adding user authentication and booking history.
- Making the backend deployment-ready with configurable paths and production server settings.

---

## 📜 License

This project is developed as an educational and practical computer vision initiative. Add an appropriate open-source license if you intend to distribute or reuse the code publicly.

---

## 💡 Project Summary

**Smart Parking System** combines frontend web development, Python Flask, and OpenCV to provide a visual parking slot detection solution.

By analysing predefined parking regions in video frames, the system identifies occupied and available spaces and displays the results through a web interface.

**Select. Detect. Park Smarter.** 🚗
