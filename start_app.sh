#!/bin/bash
# Startup script for YT-Short-Clipper with OpenCV fix

set -e

echo "🚀 Starting YT-Short-Clipper..."
echo "================================"

# Activate virtual environment
cd "$(dirname "$0")"
source venv/bin/activate

# Check OpenCV installation
echo ""
echo "🔍 Checking OpenCV installation..."

# Check if opencv-contrib-python is installed (wrong package)
if pip show opencv-contrib-python > /dev/null 2>&1; then
    echo "⚠️  Detected opencv-contrib-python (wrong package)"
    echo "🔧 Fixing OpenCV installation..."

    # Uninstall the wrong package
    pip uninstall opencv-contrib-python -y > /dev/null 2>&1 || true

    # Install the correct package
    pip install opencv-python --force-reinstall --no-deps > /dev/null 2>&1

    echo "✅ OpenCV fixed!"
else
    echo "✅ OpenCV is correctly installed"
fi

# Verify OpenCV works
python << 'EOF'
import cv2
assert hasattr(cv2, 'VideoCapture'), "VideoCapture not available!"
print(f"✅ OpenCV {cv2.__version__} ready")
EOF

if [ $? -eq 0 ]; then
    echo ""
    echo "🎉 All checks passed! Starting app..."
    echo ""
    python app.py
else
    echo ""
    echo "❌ OpenCV verification failed!"
    echo "Please run: ./fix_opencv.sh"
    exit 1
fi
