# Export Figma designs as SVG

This folder is for SVG exports from the **Returns-2026** Figma file.

## Quick export (manual)

1. Open the design in Figma:  
   [Returns-2026 (node 1384-146281)](https://www.figma.com/design/Kcxwi8qru4lrnMr0R8FCeh/Returns-2026?node-id=1384-146281&m=dev&t=RIe0UZQHkhx3YfOX-1)
2. Select the frame(s) or node(s) you want.
3. In the right panel, scroll to **Export**.
4. Click **+** → set format to **SVG** → **Export**.

Save the file(s) into this `Figma/` folder.

## Automated export (script)

If you have a [Figma personal access token](https://www.figma.com/developers/api#access-tokens):

```bash
export FIGMA_ACCESS_TOKEN="your-token-here"
./export-svg.sh
```

The script exports the node from `designs.txt` and saves it as `Figma/Returns-2026_node-1384-146281.svg`.
