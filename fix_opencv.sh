#!/bin/bash
# Fix OpenCV Installation for macOS M1

set -e

echo "🔧 Fixing OpenCV Installation for macOS M1..."
echo "=========================================="

# Activate virtual environment
source venv/bin/activate

# Uninstall existing OpenCV
echo ""
echo "📦 Uninstalling existing OpenCV packages..."
pip uninstall opencv-python opencv-python-headless opencv-contrib-python -y || true

# Check Python version
PYTHON_VERSION=$(python --version | awk '{print $2}')
echo ""
echo "Python version: $PYTHON_VERSION"

# For macOS M1, we need opencv-python with proper GUI support
echo ""
echo "📦 Installing opencv-python for macOS M1..."

# Try regular opencv-python first
pip install opencv-python

# Test the installation
echo ""
echo "🧪 Testing OpenCV installation..."
python << 'EOF'
import cv2
import sys

print(f"✅ OpenCV version: {cv2.__version__}")
print(f"✅ VideoCapture available: {hasattr(cv2, 'VideoCapture')}")
print(f"✅ VideoWriter available: {hasattr(cv2, 'VideoWriter')}")
print(f"✅ CascadeClassifier available: {hasattr(cv2, 'CascadeClassifier')}")
print(f"✅ imread available: {hasattr(cv2, 'imread')}")

if not hasattr(cv2, 'VideoCapture'):
    print("❌ ERROR: VideoCapture not available!")
    sys.exit(1)
else:
    print("🎉 OpenCV is properly installed!")
EOF

echo ""
echo "✅ OpenCV installation complete!"
echo ""
echo "Next steps:"
echo "  1. Run the app: python app.py"
echo "  2. Test video processing"
echo ""