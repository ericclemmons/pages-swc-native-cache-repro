# pages-swc-native-cache-repro

Reproduces `ERR_SWC_NATIVE_CACHE` / "Failed to load native binding" from `@swc/core` in Cloudflare Pages builds.

Pages settings: build command `npm install && npm run build`, output directory `public`.

`diagnose.sh` prints the build user and the owner and mode of each folder SWC validates.
