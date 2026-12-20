import std;
import audio_wav from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let chs: i64[2] = [0, 2];
    let bs:  i64[2] = [12, 16];
    for ci in 0..2 {
        for bi in 0..2 {
            for tr in 0..2 {
                let ch = chs[ci];
                let b = bs[bi];
                let buf = audio_wav::build_wav_fixture(ch, 44100, b, 8, tr == 1);
                let res = audio_wav::decode_wave(buf[..]);
                let exp = (ch > 0) && (b == 16) && (tr == 0);
                let post = if exp {
                    res.rc == 0 && res.frame_count == 8 && res.channels == 2
                } else {
                    res.rc > 0 && res.frame_count == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
