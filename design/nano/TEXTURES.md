# Teksturer fra Nano Banana

## Slik leverer du dem

1. Lag hvert element i Gemini, ett element per bilde. Legg ved en av skissene
   i denne mappen (for eksempel `lore_window.jpg`) hver gang, så stilen holder seg lik.
2. Lagre bildet som PNG i `design/nano/textures/` med **nøyaktig** filnavnet i tabellen.
3. Si fra. Jeg kjører `python tools/textures/convert.py`, som fjerner den grønne
   bakgrunnen, beskjærer, skalerer og lagrer TGA-filer i `WarcraftLore/Textures/`.

Du trenger ikke levere alle på en gang. Det som mangler, tegnes med kode så lenge.

## Prompt-mal

```text
Single isolated game UI asset: [BESKRIVELSE]. Same style as the attached image.
Flat front-on view, no perspective, no shadow outside the object, no text, no letters.
Centered on a solid pure green (#00FF00) background. High resolution.
```

For de to flisene (`stone_tile` og `parchment_tile`) bytter du siste linje med:
`Seamless tileable texture filling the whole square image, no border, no green.`

## Liste

| Filnavn | [BESKRIVELSE] i prompten |
|---|---|
| `corner.png` | gold ornamental corner piece with rivets, for the top-left corner of a window frame, square |
| `stone_edge.png` | one straight horizontal strip of grey stone window border with gold edge, long and thin, wide aspect ratio |
| `banner.png` | empty red cloth ribbon banner with folded ends and gold trim, for a title, wide aspect ratio |
| `ornament.png` | thin gold ornamental line flourish pointing right, the left half of a section header divider, very wide and thin |
| `divider.png` | small gold diamond centerpiece with short metal wings, for a horizontal divider bar, wide aspect ratio |
| `portrait_ring.png` | round gold ring frame with rivets, empty transparent center, square |
| `tag_button.png` | small empty rounded bronze button plate, wide aspect ratio |
| `tab.png` | empty dark leather tab button with thin gold border, wide aspect ratio |
| `bar_frame.png` | empty thin horizontal progress bar frame, dark inside with gold rim, very wide and thin |
| `inset.png` | empty dark rectangular inset frame with thin gold rim, for a search box, square |
| `shield.png` | gold shield emblem with small wings and laurel, square |
| `lion.png` | small gold lion head ornament for the top-left inner corner of a frame, square (valgfri) |
| `stone_tile.png` | dark brown stone wall texture (fliseprompt) |
| `parchment_tile.png` | light aged parchment paper texture (fliseprompt) |
