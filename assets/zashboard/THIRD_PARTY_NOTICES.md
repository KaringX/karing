# Third-party notices

## Earth textures

The Earth day, night, bump, roughness, and cloud textures in
`src/assets/images/earth/` are resized/combined derivatives of the Solar System
Scope planet textures. `background.jpg` preserves the downloaded 2K stars image.

- Source: https://www.solarsystemscope.com/textures/
- 2K stars source: https://www.solarsystemscope.com/textures/download/2k_stars.jpg
- Creator: Solar System Scope
- License: Creative Commons Attribution 4.0 International (CC BY 4.0)
  https://creativecommons.org/licenses/by/4.0/

The node-material treatment is adapted from the Three.js WebGPU TSL Earth
example (Three.js, MIT License):
https://threejs.org/examples/webgpu_tsl_earth.html

## DB-IP City Lite

The application can download `dbip-city-lite@1.0.16` on explicit user request.
The database is not bundled with this application. It is downloaded into and
queried from the user's browser storage.

- Source: https://www.npmjs.com/package/dbip-city-lite/v/1.0.16
- Data provider: DB-IP.com, https://db-ip.com/db/lite.php
- License: Creative Commons Attribution 4.0 International (CC BY 4.0)
  https://creativecommons.org/licenses/by/4.0/

IP geolocation data provided by DB-IP.com.

## Twemoji Mozilla flags font

The bundled `assets/TwemojiMozilla-flags-B12sb_Bp.woff2` is the flags-only
Twemoji Mozilla font distributed by Zashboard. It is copied unchanged from:
https://github.com/Zephyruso/zashboard/blob/57040ce91458c587edb4680c00e103258ff6f384/assets/TwemojiMozilla-flags-B12sb_Bp.woff2
The font is a subset of Twemoji Mozilla; the subsetting was performed upstream.

The Twemoji Mozilla font build is Copyright 2016-2018 Mozilla Foundation and
is licensed under the Apache License, Version 2.0. The license is provided in
`TWEMOJI_APACHE-2.0.txt`; the upstream notice is in
`TWEMOJI_MOZILLA_LICENSE.md`.

The emoji artwork is Copyright 2019 Twitter, Inc. and other Twemoji contributors,
and is licensed under Creative Commons Attribution 4.0 International:
https://creativecommons.org/licenses/by/4.0/
Artwork source: https://github.com/twitter/twemoji

Zashboard is Copyright 2024 Zephyruso and distributed under the MIT License:

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
