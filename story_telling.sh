#!/bin/bash
# StoryTeller - A simple text adventure

clear
echo "Welcome to the Mysterious Forest"
sleep 1

choices=("Go left" "Go right" "Enter cave" "Climb tree")

while true; do
  echo
  echo "You stand in a dark forest. Paths diverge before you."
  for i in "${!choices[@]}"; do
    echo "$((i+1))) ${choices[$i]}"
  done
  read -p "Choose (1-4): " opt

  case $opt in
    1)
      echo "You find an ancient chest under some leaves."
      echo "It's locked with strange symbols."
      choices=("Try to open it" "Leave it" "Take it with you")
      ;;
    2) 
      echo "A river blocks your path. The water looks deep."
      choices=("Swim across" "Follow the bank" "Build a raft")
      ;;
    3)
      echo "The cave walls glisten with moisture."
      echo "Something moves in the shadows..."
      choices=("Explore deeper" "Light a torch" "Leave quickly")
      ;;
    4)
      echo "From the treetop you see a village in the distance."
      choices=("Head toward village" "Stay in tree" "Call for help")
      ;;
    *)
      echo "Invalid choice! Try again."
      continue
      ;;
  esac

  read -p "Press enter to continue..."
  clear
done
