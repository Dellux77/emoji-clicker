#!/bin/bash
# Mind Reality Simulator

echo "Welcome to the Mind Reality Interface"
echo "Your thoughts shape reality here..."
echo "Press Ctrl+C to exit this reality"

while true; do
    read -p "Think of something: " thought
    
    # Generate random outcome
    case $((RANDOM % 10)) in
        0) echo "Your thought '$thought' manifested perfectly!" ;;
        1) echo "'$thought' appeared... but distorted" ;;
        2) echo "The universe hesitated... then granted '$thought'" ;;
        3) echo "Reality glitched. '$thought' became '$thought$RANDOM'" ;;
        4) echo "'$thought' was rejected by the cosmic firewall" ;;
        5) echo "Partial manifestation: you got half of '$thought'" ;;
        6) echo "Your '$thought' spawned 3 copies of itself" ;;
        7) echo "The thought '$thought' inverted itself" ;;
        8) echo "A cosmic being approved your '$thought'" ;;
        9) echo "ERROR: Thought '$thought' too awesome. System rebooted." ;;
    esac
    
    sleep 1
done
