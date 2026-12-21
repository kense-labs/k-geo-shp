namespace geo_shp;

import std;
import .internal.geo_shp_core;

struct ShpHeader {
    ok:         bool = false,
    rc:         i64  = 0,
    file_bytes: i64  = 0,
    version:    i64  = 0,
    shape_type: i64  = 0,
}

inline fn shp_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "truncated_shp_header"; }
    if rc == 2 { return "invalid_shp_file_code"; }
    if rc == 3 { return "invalid_shp_version"; }
    if rc == 4 { return "unsupported_shape_type"; }
    return "invalid_file_length";
}

inline fn read_shapes(hdr: const u8[:]) -> ShpHeader {
    if hdr.len < 36 {
        return ShpHeader { ok: false, rc: 1, .. };
    }
    let file_code = geo_shp_core::read_be32(hdr, 0);
    if file_code != 9994 {
        return ShpHeader { ok: false, rc: 2, .. };
    }
    let word_len = geo_shp_core::read_be32(hdr, 24);
    let file_bytes = word_len * 2;
    if word_len < 50 {
        return ShpHeader { ok: false, rc: 5, .. };
    }
    let version = geo_shp_core::read_le32(hdr, 28);
    if version != 1000 {
        return ShpHeader { ok: false, rc: 3, .. };
    }
    let stype = geo_shp_core::read_le32(hdr, 32);
    if !geo_shp_core::valid_shape_type(stype) {
        return ShpHeader { ok: false, rc: 4, .. };
    }
    return ShpHeader { ok: true, rc: 0, file_bytes: file_bytes, version: version, shape_type: stype };
}
