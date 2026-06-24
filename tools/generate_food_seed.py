#!/usr/bin/env python3
"""Generate assets/data/foods.json and download real food images."""

from __future__ import annotations

import json
import re
import subprocess
import sys
import urllib.parse
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path

from indian_food_catalog import catalog

ROOT = Path(__file__).resolve().parents[1]
OUT_JSON = ROOT / "assets" / "data" / "foods.json"
IMG_DIR = ROOT / "assets" / "images" / "foods"
SEED_VERSION = 2
USER_AGENT = "FoodAppSeed/1.0 (local dev; contact: dev@food.local)"
WORKERS = 4

LEGACY_IMAGE_IDS = {
    "paneer-butter-masala": "paneer_butter_masala.jpg",
    "jeera-rice": "jeera_rice.jpg",
    "chapati": "chapati.jpg",
    "dal-tadka": "dal_tadka.jpg",
    "scrambled-eggs": "scrambled_eggs.jpg",
    "chicken-curry": "chicken_curry.jpg",
    "idli": "idli.jpg",
    "dosa": "dosa.jpg",
    "biryani": "biryani.jpg",
    "salad": "salad.jpg",
    "banana": "banana.jpg",
    "yogurt": "yogurt.jpg",
    "oats": "oats.jpg",
    "paratha": "paratha.jpg",
    "samosa": "samosa.jpg",
}

# Accurate Wikipedia titles for the 15 home-screen staples.
STAPLE_WIKI = {
    "paneer-butter-masala": "Paneer butter masala",
    "jeera-rice": "Jeera rice",
    "chapati": "Chapati",
    "dal-tadka": "Dal tadka",
    "scrambled-eggs": "Scrambled eggs",
    "chicken-curry": "Chicken curry",
    "idli": "Idli",
    "dosa": "Dosa",
    "biryani": "Biryani",
    "salad": "Garden salad",
    "banana": "Banana",
    "yogurt": "Yogurt",
    "oats": "Oatmeal",
    "paratha": "Paratha",
    "samosa": "Samosa",
}


def slug_filename(food_id: str) -> str:
    return re.sub(r"[^a-z0-9_]+", "_", food_id.replace("-", "_")) + ".jpg"


def image_path(food_id: str) -> Path:
    name = LEGACY_IMAGE_IDS.get(food_id) or slug_filename(food_id)
    return IMG_DIR / name


def curl_json(url: str) -> dict | None:
    result = subprocess.run(
        ["curl", "-fsSL", "-A", USER_AGENT, url],
        capture_output=True,
        text=True,
        timeout=20,
        check=False,
    )
    if result.returncode != 0 or not result.stdout.strip():
        return None
    try:
        return json.loads(result.stdout)
    except json.JSONDecodeError:
        return None


def curl_download(url: str, dest: Path) -> bool:
    lower = url.lower()
    if not any(ext in lower for ext in (".jpg", ".jpeg", ".png", ".webp")):
        return False
    try:
        result = subprocess.run(
            ["curl", "-fsSL", "-A", USER_AGENT, "-o", str(dest), url],
            capture_output=True,
            timeout=20,
            check=False,
        )
    except subprocess.TimeoutExpired:
        if dest.exists():
            dest.unlink(missing_ok=True)
        return False
    return result.returncode == 0 and dest.exists() and dest.stat().st_size > 1200


def wiki_thumbnail(title: str) -> str | None:
    encoded = urllib.parse.quote(title.replace(" ", "_"))
    url = f"https://en.wikipedia.org/api/rest_v1/page/summary/{encoded}"
    data = curl_json(url)
    if not data:
        return None
    return (data.get("thumbnail") or {}).get("source")


def commons_thumbnail(search: str) -> str | None:
    params = urllib.parse.urlencode(
        {
            "action": "query",
            "generator": "search",
            "gsrsearch": search,
            "gsrnamespace": 6,
            "prop": "imageinfo",
            "iiprop": "url",
            "iiurlwidth": 500,
            "format": "json",
        }
    )
    data = curl_json(f"https://commons.wikimedia.org/w/api.php?{params}")
    if not data:
        return None
    for page in data.get("query", {}).get("pages", {}).values():
        infos = page.get("imageinfo") or []
        if infos:
            return infos[0].get("thumburl") or infos[0].get("url")
    return None


def search_terms(food: dict) -> list[str]:
    wiki = STAPLE_WIKI.get(food["id"]) or food.get("wiki") or food["name"]
    name = food["name"]
    terms = [wiki, name, f"{name} Indian food", f"{wiki} dish", f"{name} food"]
    if "tablet" in name.lower():
        terms = [wiki, f"{name} supplement", "Vitamin supplement pills"]
    seen: set[str] = set()
    out: list[str] = []
    for t in terms:
        key = t.lower()
        if key not in seen:
            seen.add(key)
            out.append(t)
    return out


def off_thumbnail(search: str) -> str | None:
    params = urllib.parse.urlencode(
        {
            "search_terms": search,
            "search_simple": "1",
            "action": "process",
            "json": "1",
            "page_size": "1",
        }
    )
    data = curl_json(f"https://world.openfoodfacts.org/cgi/search.pl?{params}")
    if not data:
        return None
    products = data.get("products") or []
    if not products:
        return None
    product = products[0]
    return product.get("image_front_url") or product.get("image_url")


def resolve_image(food: dict) -> tuple[str, bool, str | None]:
    food_id = food["id"]
    dest = image_path(food_id)

    if dest.exists() and dest.stat().st_size > 1000:
        return food_id, True, None

    for term in search_terms(food):
        thumb = wiki_thumbnail(term)
        if thumb and curl_download(thumb, dest):
            return food_id, True, None

    for term in search_terms(food)[:3]:
        thumb = commons_thumbnail(f"{term} food")
        if thumb and curl_download(thumb, dest):
            return food_id, True, None

    for term in search_terms(food)[:2]:
        thumb = off_thumbnail(term)
        if thumb and curl_download(thumb, dest):
            return food_id, True, None

    return food_id, False, f"No image for {food_id}"


def to_seed_entry(food: dict, image_file: str) -> dict:
    return {
        "id": food["id"],
        "name": food["name"],
        "imageAsset": f"assets/images/foods/{image_file}",
        "tags": food["tags"],
        "kcalPer100g": food["kcalPer100g"],
        "proteinPer100g": food["proteinPer100g"],
        "fatPer100g": food["fatPer100g"],
        "carbsPer100g": food["carbsPer100g"],
        "sugarG": food["sugarG"],
        "sodiumMg": food["sodiumMg"],
        "calciumMg": food["calciumMg"],
        "ironMg": food["ironMg"],
        "fibreG": food["fibreG"],
        "vitamins": food["vitamins"],
        "defaultPortionG": food["defaultPortionG"],
        "satietyScore": food["satietyScore"],
        "satietyMinutes": food["satietyMinutes"],
        "glycemicProfile": food["glycemicProfile"],
    }


def main() -> None:
    IMG_DIR.mkdir(parents=True, exist_ok=True)
    foods = catalog()
    total = len(foods)
    print(f"Catalog: {total} foods", flush=True)

    failed: list[str] = []
    done = 0

    with ThreadPoolExecutor(max_workers=WORKERS) as pool:
        futures = {pool.submit(resolve_image, food): food for food in foods}
        for future in as_completed(futures):
            try:
                food_id, ok, err = future.result()
            except Exception as exc:  # noqa: BLE001
                food_id = futures[future]["id"]
                ok, err = False, str(exc)
            done += 1
            if ok:
                print(f"[{done}/{total}] ok {food_id}", flush=True)
            else:
                failed.append(err or food_id)
                print(f"[{done}/{total}] FAIL {food_id}", flush=True)

    seed_foods: list[dict] = []
    for food in foods:
        dest = image_path(food["id"])
        if dest.exists() and dest.stat().st_size > 1000:
            seed_foods.append(to_seed_entry(food, dest.name))

    if len(seed_foods) < 300:
        print(f"Only {len(seed_foods)} foods have images; need >= 300", flush=True)
        if failed:
            print("Failures:", *failed[:20], sep="\n  ", flush=True)
        sys.exit(1)

    payload = {"version": SEED_VERSION, "foods": seed_foods}
    OUT_JSON.write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")
    print(f"Wrote {OUT_JSON} with {len(seed_foods)} foods (v{SEED_VERSION})", flush=True)
    if failed:
        print(f"Warnings: {len(failed)} image issues", flush=True)


if __name__ == "__main__":
    main()
