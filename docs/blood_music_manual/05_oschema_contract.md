# OSchema Binary RPC Contract

Every RPC method, request struct, response struct, and error type of `hmusic --server` is defined in `services/blood_music/oschemas/` across five domains (`library`, `song`, `spin`, `studio`, and `system` — 27 typed RPC methods) and compiled into `server/gen/` via `hoschema`.

The SVG data-model and RPC flow diagrams below are rendered directly from the live `.oschema` contract at build time.

!!oschemas path:../../services/blood_music/oschemas order:library,song,spin,studio,system name:'OSchema Contract'
