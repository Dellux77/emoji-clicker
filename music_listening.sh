#!/bin/bash
# MusicGuess - A simple song guessing game

music_dir="$HOME/Music"  # Change this to your music directory
songs=("$music_dir"/*.mp3)  # Assumes MP3 files

if [ ${#songs[@]} -eq 0 ]; then
    echo "No MP3 files found in $music_dir"
    exit 1
fi

score=0

while true; do
    clear
    rand_song="${songs[$RANDOM % ${#songs[@]}]}"
    echo "Playing a song clip..."
    timeout 10 play "$rand_song" 2>/dev/null || echo "Install 'sox' for audio playback"
    
    read -p "Guess the song title (or 'q' to quit): " guess
    [[ "$guess" == "q" ]] && break
    
    actual=$(basename "$rand_song" .mp3)
    if [[ "$guess" == "$actual" ]]; then
        echo "Correct! It was $actual"
        ((score++))
    else
        echo "Wrong! It was $actual"
    fi
    echo "Score: $score"
    sleep 2
done

echo "Final score: $score"
