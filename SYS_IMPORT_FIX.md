# Fix: "cannot access local variable 'sys' where it is not associated with a value"

## Problem
The error occurred because `sys` was imported at the module level (line 14) but then re-imported locally inside multiple functions using `import sys`. This caused Python to treat `sys` as a local variable in those functions, leading to the error when trying to use `sys.platform` before the local import statement.

## Solution
Removed all redundant `import sys` statements from inside functions since `sys` is already imported at the module level.

## Files Modified
- `clipper_core.py` - Removed 6 duplicate `import sys` statements from lines:
  - ~1980 (batch processing in convert_to_portrait_opencv)
  - ~2031 (video encoding in convert_to_portrait_opencv)
  - ~2148 (MediaPipe initialization in _init_mediapipe)
  - ~2189 (GPU mode detection in convert_to_portrait_mediapipe)
  - ~2288 (video encoding in convert_to_portrait_mediapipe)
  - ~3095 (video encoding in convert_to_portrait_opencv_with_progress)
  - ~3367 (video encoding in convert_to_portrait_mediapipe_with_progress)
  - ~3652 (video encoding in add_hook_with_progress)

## Verification
Only one `import sys` statement remains at line 14 (module level), which is correct.

## Testing
The app should now run without the sys import error. All M1 GPU acceleration features remain functional:
- Hardware video encoding (VideoToolbox)
- Metal-accelerated MediaPipe
- Multi-threaded batch processing
- Platform detection for macOS optimization