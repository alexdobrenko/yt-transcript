# yt-transcript

A fast YouTube transcript downloader. Grabs transcripts directly from YouTube's internal API and saves them as plain text files. No API key needed.

## Install as a Claude Code Skill

```bash
npx skills add alexdobrenko/yt-transcript -g -y
```

Then use it in Claude Code:

```
/yt-transcript https://www.youtube.com/watch?v=dQw4w9WgXcQ
```

## Manual Usage

### Dependencies

- [libcurl](https://curl.se/libcurl/) - HTTP requests
- [cJSON](https://github.com/DaveGamble/cJSON) - JSON parsing

Install them:

```bash
# macOS
brew install cjson curl

# Linux (Debian/Ubuntu)
sudo apt-get install libcurl4-openssl-dev libcjson-dev
```

### Build

```bash
make
```

### Run

```bash
./youtube_transcript <video_id> [language_code]
```

The transcript saves to the current directory as `{video_title}.txt`.

**Examples:**

```bash
./youtube_transcript dQw4w9WgXcQ en
./youtube_transcript dQw4w9WgXcQ es    # Spanish
```

## How It Works

Uses YouTube's internal iOS client API (`get_transcript` endpoint) to fetch transcript data. Constructs the same protobuf-encoded request that the YouTube iOS app makes, so it works without authentication or API keys.
