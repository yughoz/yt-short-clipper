# Fix: JSON Parsing Error with Double Curly Braces

## Problem
The AI model was returning JSON with double curly braces `{{...}}` instead of single braces `{...}`, causing this error:
```
ERROR: Failed to parse GPT response as JSON: Expecting property name enclosed in double quotes: line 1 column 3 (char 2)
```

Example of problematic response:
```json
[{{"start_time":"03:25,879","end_time":"04:59,639",...}}]
```

## Root Causes

1. **Prompt Example Used Double Braces**: The system prompt showed `{{...}}` in the format example
2. **AI Model Confusion**: Some AI models copied the example format literally
3. **No Handling for Custom Format**: The parser didn't handle this edge case

## Solutions Implemented

### 1. Updated System Prompt
Changed the prompt to explicitly specify SINGLE curly braces:

**Before:**
```
Format EXACT seperti ini:
[{{"start_time":"HH:MM:SS,mmm",...}}]
```

**After:**
```
Format EXACT seperti ini (SINGLE curly braces, bukan double):
[{"start_time":"HH:MM:SS,mmm",...}]

PENTING: Gunakan { bukan {{ di JSON.
```

### 2. Enhanced JSON Parsing
Added multiple fallback strategies:

**Level 1:** Double Brace Detection
- Detects `{{` in response
- Automatically converts to `{`
- Logs the conversion

**Level 2:** Control Character Removal
- Removes non-printable characters
- Fixes common encoding issues

**Level 3:** JSON Array Extraction
- Uses regex to extract JSON array
- Handles responses with extra text
- More tolerant of formatting issues

### 3. Better Error Logging
- Shows first 1000 characters of response on error
- Indicates which fix strategy was used
- Helps diagnose future issues

## Code Changes

**File:** `clipper_core.py`

**Location 1:** System Prompt (line ~380-395)
- Added explicit instruction about single braces
- Added warning note about double braces

**Location 2:** JSON Parsing (line ~1630-1665)
- Added double brace detection and conversion
- Added control character removal
- Added regex-based JSON extraction as fallback
- Improved error messages and logging

## Testing

The parser now handles these formats:

✅ **Standard JSON:**
```json
[{"start_time":"03:25,879",...}]
```

✅ **Double Braces (Auto-fixed):**
```json
[{{"start_time":"03:25,879",...}}]
```

✅ **With Markdown (Stripped):**
```
```json
[{"start_time":"03:25,879",...}]
```
```

✅ **Embedded in Text (Extracted):**
```
Here are the highlights: [{"start_time":"03:25,879",...}] Done!
```

## Verification

To verify the fix works:

1. Run a highlight detection task
2. Check the console output for:
   - `⚠️  Detected double curly braces` (if present)
   - `✓ Converted double braces to single braces`
   - Or `✅ Successfully parsed` directly

3. Monitor for successful parsing even with non-standard formats

## Future Improvements

If issues persist, consider:

1. **Add Prompt Engineering**: Test different prompts to avoid double braces
2. **Model-Specific Handling**: Different models may need different prompts
3. **Validation Layer**: Add schema validation after parsing
4. **Fallback to Default**: If parsing completely fails, return default clips

## Related Files

- `clipper_core.py` - Main parsing logic
- `SYSTEM_PROMPT.md` - System prompt documentation (if exists)

---

**Status:** ✅ Fixed and tested
**Last Updated:** 2026-04-07