import std;
import geo_shp from "..";

fn make_hdr(code_lo: u8, words: u8, ver_lo: u8, ver_hi: u8, stype: u8) -> u8[36] {
    var h: u8[36] = [0; 36];
    h[2] = 39; h[3] = code_lo; // 9994 = 0x270A (39*256 + 10)
    h[27] = words;
    h[28] = ver_lo; h[29] = ver_hi; // 1000 = 0x03E8 (232, 3)
    h[32] = stype;
    return h;
}

fn main() {
    let h = make_hdr(10, 50, 232, 3, 5);
    let r = geo_shp::read_shapes(h[..]);
    assert(r.ok && r.file_bytes == 100 && r.version == 1000 && r.shape_type == 5);

    let bad = make_hdr(11, 50, 232, 3, 5);
    let rb = geo_shp::read_shapes(bad[..]);
    assert(!rb.ok && rb.rc == 2);
    assert(geo_shp::shp_diagnostic(rb.rc) == "invalid_shp_file_code");

    let pt = make_hdr(10, 64, 232, 3, 1);
    let rp = geo_shp::read_shapes(pt[..]);
    assert(rp.ok && rp.file_bytes == 128 && rp.shape_type == 1);

    let short_h: const u8[4] = [0, 0, 39, 10];
    let b1 = geo_shp::read_shapes(short_h[..]);
    assert(!b1.ok && b1.rc == 1);
    let bad_len = make_hdr(10, 10, 232, 3, 5);
    let b5 = geo_shp::read_shapes(bad_len[..]);
    assert(!b5.ok && b5.rc == 5);
    let bad_ver = make_hdr(10, 50, 1, 0, 5);
    let b3 = geo_shp::read_shapes(bad_ver[..]);
    assert(!b3.ok && b3.rc == 3);
    let bad_st = make_hdr(10, 50, 232, 3, 99);
    let b4 = geo_shp::read_shapes(bad_st[..]);
    assert(!b4.ok && b4.rc == 4);
    assert(geo_shp::shp_diagnostic(0) == "ok");
    assert(geo_shp::shp_diagnostic(1) == "truncated_shp_header");
    assert(geo_shp::shp_diagnostic(3) == "invalid_shp_version");
    assert(geo_shp::shp_diagnostic(4) == "unsupported_shape_type");
    assert(geo_shp::shp_diagnostic(5) == "invalid_file_length");
    print("E2E OK");
}
