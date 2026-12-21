namespace audio_wav;

import std;
import .internal.audio_wav_core;

struct WaveInfo {
    ok:              bool = false,
    rc:              i64  = 0,
    channels:        i64  = 0,
    sample_rate:     i64  = 0,
    bits_per_sample: i64  = 0,
    frame_count:     i64  = 0,
}

inline fn wav_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_riff_wave_header"; }
    if rc == 2 { return "unsupported_pcm_format"; }
    if rc == 3 { return "truncated_wave_data"; }
    return "unknown_error";
}

inline fn build_wav_fixture(channels: i64, sample_rate: i64, bits: i64, frames: i64, trunc: bool) -> u8[>..] {
    return audio_wav_core::build_wav(channels, sample_rate, bits, frames, trunc);
}

inline fn decode_wave(data: const u8[:]) -> WaveInfo {
    if data.len < 44 || data[0] != 82 || data[1] != 73 || data[2] != 70 || data[3] != 70 || data[8] != 87 || data[9] != 65 || data[10] != 86 || data[11] != 69 {
        return WaveInfo { ok: false, rc: 1, .. };
    }
    let fmt = audio_wav_core::u16_le(data, 20);
    let ch = audio_wav_core::u16_le(data, 22);
    let sr = audio_wav_core::u32_le(data, 24);
    let bits = audio_wav_core::u16_le(data, 34);
    if (fmt != 1 && fmt != 3) || ch <= 0 || ch > 8 || sr <= 0 || (bits != 8 && bits != 16 && bits != 24 && bits != 32) {
        return WaveInfo { ok: false, rc: 2, .. };
    }
    let data_sz = audio_wav_core::u32_le(data, 40);
    let frame_bytes = ch * (bits / 8);
    if 44 + data_sz > data.len {
        return WaveInfo { ok: false, rc: 3, .. };
    }
    if (data_sz % frame_bytes) != 0 {
        return WaveInfo { ok: false, rc: 3, .. };
    }
    return WaveInfo { ok: true, rc: 0, channels: ch, sample_rate: sr, bits_per_sample: bits, frame_count: data_sz / frame_bytes };
}
