# Background stars

`stars.json` holds the 585 stars behind the globe on the home page (drawn by the script in `index.html`): a real patch of sky, with
Orion on the left, the Pleiades near the middle and Aries on the right.

Each star is `[x, y, magnitude, color]`: degrees right of the middle of the screen, degrees below the top, apparent
magnitude (smaller is brighter) and color index B-V (negative is blue, above 1 is orange).

| Source | Credit |
|---|---|
| Yale Bright Star Catalog, 5th edition (`heasarc_bsc5p.tdat.gz`) | Hoffleit & Warren, 1991, from NASA's HEASARC archive |

The patch is every star up to magnitude 6.2 (about the faintest the eye can see) in a field 94 by 40 degrees, in stereographic
projection around right ascension 47.0, declination 13.3 (J2000), turned 28.8 degrees clockwise. Stars without a color in the
catalog get 0.5.

The catalog is at https://heasarc.gsfc.nasa.gov/W3Browse/star-catalog/bsc5p.html .
