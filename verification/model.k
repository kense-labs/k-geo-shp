import std;
import geo_shp from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let codes:  const u8[2] = [10, 11];
    let vers:   const u8[2] = [232, 233];
    let stypes: const u8[4] = [1, 3, 5, 9];
    for ci in 0..2 {
        for vi in 0..2 {
            for si in 0..4 {
                var h: u8[36] = [0; 36];
                h[2] = 39; h[3] = codes[ci];
                h[27] = 50;
                h[28] = vers[vi]; h[29] = 3;
                h[32] = stypes[si];
                let exp = codes[ci] == 10 && vers[vi] == 232 && stypes[si] != 9;
                let r = geo_shp::read_shapes(h[..]);
                let post = if exp { r.rc == 0 && r.file_bytes == 100 && r.version == 1000 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
