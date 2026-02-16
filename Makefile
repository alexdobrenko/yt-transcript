CC = gcc
CFLAGS = -Wall -O2
TARGET = youtube_transcript
SRC = youtube_transcript.c

UNAME_S := $(shell uname -s)

ifeq ($(UNAME_S),Darwin)
    # macOS with Homebrew
    BREW_PREFIX := $(shell brew --prefix 2>/dev/null || echo /opt/homebrew)
    CFLAGS += -I$(BREW_PREFIX)/include
    LDFLAGS = -L$(BREW_PREFIX)/lib -lcurl -lcjson
else
    # Linux
    LDFLAGS = -lcurl -lcjson
endif

all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) -o $(TARGET) $(SRC) $(LDFLAGS)

deps:
ifeq ($(UNAME_S),Darwin)
	brew install cjson curl
else
	sudo apt-get update && sudo apt-get install -y libcurl4-openssl-dev libcjson-dev
endif

clean:
	rm -f $(TARGET)

.PHONY: all deps clean
