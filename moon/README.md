# Moon background maps

Equirectangular maps for the Moon mode of the globe on the home page (drawn by the WebGL shader in `index.html`).
All but `earth.webp` are cropped to latitudes +90°..-22.5° (the only part the horizon view shows), and all are re-encoded as WebP.

| File | Source | Credit / status |
|---|---|---|
| `ground.webp`, `ground-small.webp` | CGI Moon Kit color map from the LRO camera (`lroc_color_poles_8k.tif`) | NASA's Scientific Visualization Studio — public domain |
| `slope-east.webp`, `slope-north.webp`, and `-small` versions | Slopes computed from the CGI Moon Kit elevation maps from the LRO laser altimeter (`ldem_64_uint.tif`; `ldem_16_uint.tif` for the small ones) | NASA's Scientific Visualization Studio — public domain |
| `earth.webp` | NASA Blue Marble 2002 (`Land_ocean_ice_2048.jpg`), with the clouds of `earth/clouds.webp`; south of -22.5° those are mirrored from the north | NASA Earth Observatory — public domain |

In the slope maps, gray 0..255 stands for a slope of -0.6..+0.6 (rise over run) toward the east or the north.
The CGI Moon Kit is at https://svs.gsfc.nasa.gov/4720/ .
