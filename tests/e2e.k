import std;
import audio_wav from "..";

fn main() {
    let raw = audio_wav::build_wav_fixture(2, 48000, 16, 10, false);
    let r = audio_wav::decode_wave(raw[..]);
    assert(r.ok && r.channels == 2 && r.sample_rate == 48000 && r.bits_per_sample == 16 && r.frame_count == 10);

    let trunc = audio_wav::build_wav_fixture(2, 48000, 16, 10, true);
    let e = audio_wav::decode_wave(trunc[..]);
    assert(!e.ok && e.rc == 3);
    assert(audio_wav::wav_diagnostic(e.rc) == "truncated_wave_data");
    assert(audio_wav::wav_diagnostic(0) == "ok");
    assert(audio_wav::wav_diagnostic(1) == "invalid_riff_wave_header");
    assert(audio_wav::wav_diagnostic(2) == "unsupported_pcm_format");
    assert(audio_wav::wav_diagnostic(3) == "truncated_wave_data");
    assert(audio_wav::wav_diagnostic(99) == "unknown_error");
    let cov_r_1 = audio_wav::decode_wave("");
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    let cov_bf = audio_wav::build_wav_fixture(2, 48000, 12, 10, false);
    let cov_e2 = audio_wav::decode_wave(cov_bf[..]);
    assert(!cov_e2.ok && cov_e2.rc == 2);
    var cov_ua = audio_wav::build_wav_fixture(2, 48000, 16, 10, false);
    cov_ua[40] = 3;
    let cov_e3 = audio_wav::decode_wave(cov_ua[..]);
    assert(!cov_e3.ok && cov_e3.rc == 3);
    print("E2E OK");
}
