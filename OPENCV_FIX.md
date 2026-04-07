# Fix: OpenCV VideoCapture Import Error

## Problem
```
ERROR: module 'cv2' has no attribute 'VideoCapture'
```

## Root Cause
The OpenCV package installed was `opencv-contrib-python` which may have compatibility issues or was installed incorrectly. The app needs the standard `opencv-python` package with full GUI support.

## Solution

### Quick Fix (Recommended)
Run the automated fix script:
```bash
./fix_opencv.sh
```

### Manual Fix

1. **Activate your virtual environment:**
```bash
cd /Users/mac/Paratekno/ATT/kodingan/GIT/yt-short-clipper
source venv/bin/activate
```

2. **Uninstall all OpenCV packages:**
```bash
pip uninstall opencv-python opencv-python-headless opencv-contrib-python -y
```

3. **Install standard opencv-python:**
```bash
pip install opencv-python
```

4. **Verify the installation:**
```bash
python -c "import cv2; print(f'OpenCV {cv2.__version__}'); print(f'VideoCapture: {hasattr(cv2, \"VideoCapture\")}')"
```

Expected output:
```
OpenCV 4.x.x
VideoCapture: True
```

## Why This Happens

1. **Conflicting Packages:** Having both `opencv-python-headless` and `opencv-contrib-python` installed
2. **Wrong Package Type:** `headless` version doesn't include GUI features needed for video capture
3. **Installation Order:** Sometimes packages get installed in wrong order

## Updated Requirements

The `requirements.txt` has been updated to use only `opencv-python`:
```
opencv-python>=4.8.0  # Standard OpenCV with GUI support
```

## Verification

After fixing, test these critical OpenCV functions:

```python
import cv2

# Test video capture
print(f"✓ VideoCapture: {hasattr(cv2, 'VideoCapture')}")

# Test video writer
print(f"✓ VideoWriter: {hasattr(cv2, 'VideoWriter')}")

# Test image I/O
print(f"✓ imread: {hasattr(cv2, 'imread')}")
print(f"✓ imwrite: {hasattr(cv2, 'imwrite')}")

# Test face detection
print(f"✓ CascadeClassifier: {hasattr(cv2, 'CascadeClassifier')}")

# Test video properties
print(f"✓ CAP_PROP_FRAME_WIDTH: {hasattr(cv2, 'CAP_PROP_FRAME_WIDTH')}")
```

All should return `True`.

## For M1 GPU Performance

The standard `opencv-python` package works fine with M1 GPU acceleration. The VideoToolbox hardware encoding is handled at the FFmpeg level, not the OpenCV level.

## Troubleshooting

### Issue: Still getting the same error
**Solution:**
```bash
# Completely remove virtual environment
rm -rf venv

# Recreate it
python3 -m venv venv
source venv/bin/activate

# Install requirements
pip install -r requirements.txt
```

### Issue: Import error but different message
**Solution:** Check Python version
```bash
python --version  # Should be 3.10+
```

### Issue: OpenCV works but video processing fails
**Solution:** Verify FFmpeg is installed
```bash
ffmpeg -version
```

## Files Modified

1. **requirements.txt** - Simplified to use only `opencv-python`
2. **fix_opencv.sh** - New automated fix script

## Next Steps

1. Run `./fix_opencv.sh`
2. Test the app: `python app.py`
3. Process a video to verify everything works

---

**Status:** ✅ Fix available
**Last Updated:** 2026-04-07