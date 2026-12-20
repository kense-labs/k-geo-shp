namespace geo_shp_core;

import std;

fn read_be32(b: const u8[:], off: i64) -> i64 {
    return (b[off] as i64) * 16777216 + (b[off + 1] as i64) * 65536 + (b[off + 2] as i64) * 256 + (b[off + 3] as i64);
}

fn read_le32(b: const u8[:], off: i64) -> i64 {
    return (b[off] as i64) + (b[off + 1] as i64) * 256 + (b[off + 2] as i64) * 65536 + (b[off + 3] as i64) * 16777216;
}

fn valid_shape_type(t: i64) -> bool {
    return t == 0 || t == 1 || t == 3 || t == 5 || t == 8;
}
