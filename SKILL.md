---
name: yt-transcript
description: Download YouTube video transcripts using YouTube's internal API
allowed-tools: Bash
user-invocable: true
---

# /yt-transcript

Download a YouTube video's transcript to a text file.

## Usage

```
/yt-transcript <youtube_url_or_video_id> [language_code]
```

## Arguments

- `$ARGUMENTS` contains the YouTube URL (or bare video ID) and optional language code
- If no language code is provided, defaults to `en`

## Instructions

When the user runs this skill:

1. **Parse the input.** Extract the video ID from `$ARGUMENTS`. Handle these formats:
   - `https://www.youtube.com/watch?v=VIDEO_ID`
   - `https://youtu.be/VIDEO_ID`
   - `https://youtube.com/embed/VIDEO_ID`
   - Bare video ID (11 chars, alphanumeric + underscore + dash)
   - If a second argument is present, use it as the language code. Default: `en`

2. **Find the skill directory.** The binary and source live next to this SKILL.md file. Determine the directory:
   ```bash
   SKILL_DIR="$(cd "$(dirname "$0")" 2>/dev/null && pwd)" || SKILL_DIR="<path to directory containing this SKILL.md>"
   ```
   You can find it by looking at where this SKILL.md is located.

3. **Check if the binary exists.** Look for `youtube_transcript` in the skill directory.
   - If it exists, skip to step 5.
   - If not, proceed to step 4.

4. **Build the binary.**
   - Check for dependencies: `which brew` or `which apt-get`, then check for libcurl and cjson headers.
   - If deps are missing, install them:
     - macOS: `brew install cjson curl`
     - Linux: `sudo apt-get update && sudo apt-get install -y libcurl4-openssl-dev libcjson-dev`
   - Compile: run `make` in the skill directory.
   - If compilation fails, show the error and stop.

5. **Run the transcript downloader.**
   ```bash
   cd "<user's current working directory>"
   "<skill_directory>/youtube_transcript" "<video_id>" "<language_code>"
   ```
   The binary saves the transcript as `{video_title}.txt` in the current directory.

6. **Report the result.** Tell the user:
   - The filename where the transcript was saved
   - Roughly how many lines it contains (`wc -l` on the file)
