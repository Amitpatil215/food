#!/usr/bin/env bash
# Replace placeholder food images with royalty-free Unsplash photos.
# Run from project root: bash scripts/download_food_images.sh

set -euo pipefail
DIR="assets/images/foods"
mkdir -p "$DIR"

download() {
  local file="$1" url="$2"
  echo "Downloading $file..."
  curl -fsSL "$url" -o "$DIR/$file"
}

download paneer_butter_masala.jpg "https://images.unsplash.com/photo-1585937421612-70a008296fbe?w=600&q=80"
download jeera_rice.jpg "https://images.unsplash.com/photo-1516684669134-de6f7c473f2f?w=600&q=80"
download chapati.jpg "https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?w=600&q=80"
download dal_tadka.jpg "https://images.unsplash.com/photo-1546833999-b9f581a1996d?w=600&q=80"
download scrambled_eggs.jpg "https://images.unsplash.com/photo-1525351484163-7529414344d8?w=600&q=80"
download chicken_curry.jpg "https://images.unsplash.com/photo-1604908177525-45178c455f9d?w=600&q=80"
download idli.jpg "https://images.unsplash.com/photo-1589301760015-d4f5c7a1f08c?w=600&q=80"
download dosa.jpg "https://images.unsplash.com/photo-1630384060420-37bb46d78c44?w=600&q=80"
download biryani.jpg "https://images.unsplash.com/photo-1563379091339-03246963d96a?w=600&q=80"
download salad.jpg "https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=600&q=80"
download banana.jpg "https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?w=600&q=80"
download yogurt.jpg "https://images.unsplash.com/photo-1488477181946-6428a0291777?w=600&q=80"
download oats.jpg "https://images.unsplash.com/photo-1517673400764-00f54fb93e8e?w=600&q=80"
download paratha.jpg "https://images.unsplash.com/photo-1626074353762-517a5e7f62ce?w=600&q=80"
download samosa.jpg "https://images.unsplash.com/photo-1606491956689-2ea866854773?w=600&q=80"

echo "Done — 15 food images in $DIR"
