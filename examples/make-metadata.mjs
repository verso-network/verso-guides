// VERSO starter: write one metadata file per token for a generative collection.
// Guide: guides/generative-collection.md
//
//   node make-metadata.mjs <count> <images-link> "<collection name>"
//   node make-metadata.mjs 100 ar://YOUR_IMAGES_FOLDER_ID "Back of the Painting"
//
// Makes a folder called metadata with 1.json, 2.json ... one per image.

import { mkdirSync, writeFileSync } from "node:fs";

const [count, imagesLink, name] = process.argv.slice(2);
if (!count || !imagesLink || !name) {
  console.log('Usage: node make-metadata.mjs <count> <images-link> "<collection name>"');
  process.exit(1);
}

const base = imagesLink.endsWith("/") ? imagesLink : imagesLink + "/";
mkdirSync("metadata", { recursive: true });

for (let i = 1; i <= Number(count); i++) {
  const meta = {
    name: `${name} #${i}`,
    description: "Write a line about the collection here.",
    image: `${base}${i}.png`,
    attributes: [{ trait_type: "Seed", value: i }],
  };
  writeFileSync(`metadata/${i}.json`, JSON.stringify(meta, null, 2));
}
console.log(`Wrote ${count} files to the metadata folder.`);
