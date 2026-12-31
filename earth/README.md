# Earth background maps

Equirectangular maps for the rotating globe on the home page (drawn by the WebGL shader in `index.html`).
Each is cropped to latitudes +90°..-22.5° (the only part the horizon view shows) and re-encoded as WebP.

| File | Source | Credit / status |
|---|---|---|
| `day.webp`, `day-small.webp` | NASA Blue Marble Next Generation, October (`world.topo.bathy.200410.3x21600x10800.jpg`) | NASA Earth Observatory — public domain |
| `night.webp` | NASA Black Marble 2016 (`BlackMarble_2016_3km.jpg`), city lights | NASA Earth Observatory — public domain |
| `clouds.webp` | NASA Blue Marble cloud layer (`cloud_combined_8192.tif`) | NASA Earth Observatory — public domain |
| `slope-east.webp`, `slope-north.webp`, and `-small` versions | Slopes computed from the ETOPO 2022 elevation map (`ETOPO_2022_v1_60s_N90W180_surface.tif`) | NOAA National Centers for Environmental Information, https://doi.org/10.25921/fd45-gt74 — public domain |

NASA imagery is not copyrighted; see https://www.nasa.gov/nasa-brand-center/images-and-media/ .

In the slope maps, gray 1..255 stands for a slope of -0.12..+0.12 (rise over run) toward the east or the north, and 128 is level.
Everything at or below sea level is level, and so are the Great Lakes and Lake Baikal, whose beds are in the elevation map.
ETOPO 2022 is at https://www.ncei.noaa.gov/products/etopo-global-relief-model .
