#!/bin/bash
# MiniMovieGen - Type what you want to see

while read -p "Movie idea (e.g. 'space zombies'): " idea; do
  clear
  echo "Generating: ${idea^} The Movie"
  echo "-------------------------"
  echo "Tagline: '$(shuf -n1 <<< "In a world|When|After|Before"|tr -d '\n') ${idea}'"
  echo "Starring: $(shuf -n1 <<< "Tom Hanks|The Rock|Meryl Streep|A CGI hamster"|tr -d '\n')"
  echo "Genre: $(shuf -n1 <<< "horror|rom-com|documentary|silent film"|tr -d '\n')"
  echo "Rating: $((1 + RANDOM % 5))/5 stars"
  echo "-------------------------"
done
