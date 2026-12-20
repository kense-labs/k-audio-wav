namespace audio_wav_core;

import std;

fn u16_le(b: const u8[:], off: i64) -> i64 {
    return (b[off] as i64) + (b[off + 1] as i64) * 256;
}

fn u32_le(b: const u8[:], off: i64) -> i64 {
    return (b[off] as i64) + (b[off + 1] as i64) * 256 + (b[off + 2] as i64) * 65536 + (b[off + 3] as i64) * 16777216;
}

fn push_u16_le(out: u8[>..]&, v: i64) {
    out.push((v % 256) as u8);
    out.push(((v / 256) % 256) as u8);
}

fn push_u32_le(out: u8[>..]&, v: i64) {
    out.push((v % 256) as u8);
    out.push(((v / 256) % 256) as u8);
    out.push(((v / 65536) % 256) as u8);
    out.push(((v / 16777216) % 256) as u8);
}

fn build_wav(channels: i64, sample_rate: i64, bits: i64, frames: i64, trunc: bool) -> u8[>..] {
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
