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
    print("E2E OK");
}
