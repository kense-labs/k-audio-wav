namespace audio_wav_core;

import std;

inline fn u16_le(b: const u8[:], off: i64) -> i64 {
    let i0 = off; let i1 = off + 1; let b0: i64 = if i0 >= 0 && i0 < b.len { b[i0] } else { 0 }; let b1: i64 = if i1 >= 0 && i1 < b.len { b[i1] } else { 0 }; return b0 | (b1 << 8);
}

inline fn u32_le(b: const u8[:], off: i64) -> i64 {
    let i0 = off; let i1 = off + 1; let i2 = off + 2; let i3 = off + 3; let b0: i64 = if i0 >= 0 && i0 < b.len { b[i0] } else { 0 }; let b1: i64 = if i1 >= 0 && i1 < b.len { b[i1] } else { 0 }; let b2: i64 = if i2 >= 0 && i2 < b.len { b[i2] } else { 0 }; let b3: i64 = if i3 >= 0 && i3 < b.len { b[i3] } else { 0 }; return b0 | (b1 << 8) | (b2 << 16) | (b3 << 24);
}

inline fn push_u16_le(out: u8[>..]&, v: i64) {
    out.push((v & 255) as u8);
    out.push(((v >> 8) & 255) as u8);
}

inline fn push_u32_le(out: u8[>..]&, v: i64) {
    out.push((v & 255) as u8);
    out.push(((v >> 8) & 255) as u8);
    out.push(((v >> 16) & 255) as u8);
    out.push(((v >> 24) & 255) as u8);
}

inline fn build_wav(channels: i64, sample_rate: i64, bits: i64, frames: i64, trunc: bool) -> u8[>..] {
    let bps = if bits > 0 { bits / 8 } else { 2 };
    let block_align = (if channels > 0 { channels } else { 1 }) * bps;
    let data_sz = frames * block_align;
    var out: u8[>..] = [];
    out.append("RIFF");
    push_u32_le(out, 36 + data_sz);
    out.append("WAVE");
    out.append("fmt ");
    push_u32_le(out, 16);
    push_u16_le(out, 1);
    push_u16_le(out, channels);
    push_u32_le(out, sample_rate);
    push_u32_le(out, sample_rate * block_align);
    push_u16_le(out, block_align);
    push_u16_le(out, bits);
    out.append("data");
    push_u32_le(out, data_sz);
    let actual = if trunc && data_sz >= 4 { data_sz - 4 } else { data_sz };
    for _ in 0..actual { out.push(0); }
    return out;
}
