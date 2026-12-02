# Art and metadata

**At the end:** your artwork and its metadata will be stored somewhere that lasts, with a link ready to mint.

**Time:** about 15 minutes · **You need:** [What an NFT actually is](nfts-explained.md), a finished artwork file

An NFT is only as permanent as the place its art lives. A link to your own website or a Google Drive dies the day you stop paying or tidy up. Use one of these three instead.

* * *
## Where art can live

| Where | Lasts | Costs | Link looks like |
|---|---|---|---|
| **Arweave** | Paid once, designed to last for good | A small one-off fee by file size | `ar://…` |
| **IPFS** | As long as someone keeps it "pinned" | Free tiers, then monthly | `ipfs://…` |
| **On chain** | As long as the chain | Expensive for images, fine for small SVGs and code | `data:…` |

**Lean:** Arweave for most art. On chain for small generative work ([Onchain SVG](onchain-svg.md)). IPFS is fine if you'll keep pinning it, or pin it with more than one service.

* * *
## Steps

### 1. Upload the image

Use an Arweave upload app (ArDrive is one that's been around for years) or a pinning service for IPFS. Make the file **public**. Copy its ID or link.

### 2. Write the metadata

A text file called `1.json`:

```json
{
  "name": "Title of the piece",
  "description": "A line or two in your words. Include the license, e.g. All rights reserved.",
  "image": "ar://YOUR_IMAGE_ID",
  "attributes": [
    { "trait_type": "Medium", "value": "Digital painting" },
    { "trait_type": "Year", "value": "2026" }
  ]
}
```

For video, sound, 3D or an interactive piece, also add `"animation_url": "ar://…"` pointing at the file, and keep `image` as a still preview.

### 3. Upload the metadata too

Upload `1.json` the same way. Its link (`ar://METADATA_ID`) is what goes in the contract. Not the image link: the metadata link.

### 4. Check both links

Paste each into a gateway in your browser to check they open: for Arweave, `https://arweave.net/YOUR_ID`; for IPFS, `https://ipfs.io/ipfs/YOUR_CID`. The JSON should show, and its image link should show the art.

* * *
## Things that save time

- **For a collection, upload a folder,** not single files. On IPFS the folder gets one CID and each file is `ipfs://CID/1.json`. On Arweave, the upload tool makes a **manifest** for the folder; its ID is the one that works as `ar://MANIFEST_ID/1.json`, not the folder ID the app shows in its file browser. Whichever you use, open `https://arweave.net/ID/1.json` (or the IPFS gateway) before you put it in a contract. See [Generative collection](generative-collection.md).
- **Keep the originals** in your own backup too. Storage keeps a copy, not your only copy.

* * *
## Ask your AI

> Check this NFT metadata JSON is valid and has everything marketplaces need. Tell me if anything's missing or wrong: [paste it]

* * *
## If it went wrong

- **The image doesn't show on a marketplace** → check the JSON has no typos (a missing comma breaks the whole file) and that `image` uses the image's link, not the metadata's. Marketplaces can take a while to refresh; most have a "refresh metadata" button.
- **Gateway says not found** → new uploads can take a few minutes to appear.

* * *
## Words used

[metadata](../glossary.md#metadata) · [Arweave](../glossary.md#arweave) · [IPFS](../glossary.md#ipfs) · [gateway](../glossary.md#gateway)

**Next:** [Mint without code](mint-no-code.md) or [Deploy a contract](deploy-a-contract.md)
