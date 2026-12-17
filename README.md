**[Türkçe](README.tr.md) · [English](#nilly-nano) · [GitHub](https://github.com/nextbig-app/nilly-nano-tts) · [Hugging Face](https://huggingface.co/nextbigapp/Nilly-Nano-TTS)**

![Nilly Nano by NextBigApp · Offline Turkish text to speech with a Rust CLI and HTTP server](charts/github-cover.png)

# Nilly Nano

Developed by **[NextBigApp](https://nextbig.app)** · Turkish text-to-speech · INT8

**A Turkish voice that runs on a watch.** On Apple Watch Ultra 2, Nano synthesized 497.8 seconds of speech in 13.95 seconds. On a Raspberry Pi 4, the same voice runs behind a local HTTP endpoint.

[Installation](#installation) · [Nilly Mini](#meet-nilly-mini) · [Listen](#hear-the-voice) · [Quickstart](#generate-your-first-wav) · [HTTP API](#stream-from-localhost) · [Benchmarks](#five-physical-devices) · [Limitations](#where-it-fits)

Nilly Nano takes Turkish text and returns 24 kHz mono audio. Once the runtime and voice file are present, synthesis works offline without Python, a cloud account, or an API key.

**Built for on-device use.** Nilly Nano runs on phones, watches, laptops, and single-board computers without a network or server. The engine is written in Rust, from text normalization and pronunciation to the reader and vocoder, and needs no Python, ML framework, or GPU.

## Hear the voice

[**01 Greeting**](samples/welcome.wav)

https://github.com/user-attachments/assets/2284e499-b9ef-412a-ba77-d3684aa362e2

[**02 Time**](samples/time.wav)

https://github.com/user-attachments/assets/99b120f6-6bda-4099-a26a-deb16cb20f7f

[**03 Discount**](samples/discount.wav)

https://github.com/user-attachments/assets/fd428eef-2f60-4ba8-a924-4ccd40565e5a

![Waveforms of the three recordings, with peak levels scaled separately for each clip](charts/voice-prints.png)

| WAV | Turkish input | Listen for |
| --- | --- | --- |
| [01 · 1.96 s](samples/welcome.wav) | Bugün size nasıl yardımcı olabilirim? | A question at conversational speed |
| [02 · 2.69 s](samples/time.wav) | Toplantı yarın saat 14:30’da başlayacak. | A clock time with a Turkish suffix |
| [03 · 2.88 s](samples/discount.wav) | Bu hafta tüm kitaplarda %25 indirim var. | A percentage inside a sentence |

All three clips use the same neutral voice at default speed. The engine receives the text exactly as printed.

## Installation

### 1. Choose your download

On Linux or macOS, open Terminal and run `uname -sm`. Match the result to the table below. Download one archive from [Releases](https://github.com/nextbig-app/nilly-nano-tts/releases/tag/v1.0.0). On Windows, check **Settings → System → About → System type**. Choose AMD64 for 64-bit Intel or AMD processors, ARM64 for Windows on Arm, or i686 for 32-bit Windows.

**Model file** · [runtime/nilly-nano-int8.bin](https://github.com/nextbig-app/nilly-nano-tts/blob/main/runtime/nilly-nano-int8.bin) · INT8 · 1,051,880 bytes

Choose a package below for the matching runtime and model. If you already have the runtime, place the model file next to the executable in `runtime/`.

| Platform | Package |
| --- | --- |
| Windows x64 · Intel / AMD | [nilly-nano-windows-amd64.zip](https://github.com/nextbig-app/nilly-nano-tts/releases/download/v1.0.0/nilly-nano-windows-amd64.zip) |
| Windows ARM64 | [nilly-nano-windows-arm64.zip](https://github.com/nextbig-app/nilly-nano-tts/releases/download/v1.0.0/nilly-nano-windows-arm64.zip) |
| Windows x86 · 32-bit · SSE2 | [nilly-nano-windows-i686.zip](https://github.com/nextbig-app/nilly-nano-tts/releases/download/v1.0.0/nilly-nano-windows-i686.zip) |
| `Linux x86_64` · Intel or AMD | [nilly-nano-linux-amd64.tar.gz](https://github.com/nextbig-app/nilly-nano-tts/releases/download/v1.0.0/nilly-nano-linux-amd64.tar.gz) |
| `Linux i686` · 32-bit x86 with SSE2 | [nilly-nano-linux-i686.tar.gz](https://github.com/nextbig-app/nilly-nano-tts/releases/download/v1.0.0/nilly-nano-linux-i686.tar.gz) |
| `Linux aarch64` · ARM64, including 64-bit Raspberry Pi OS | [nilly-nano-linux-arm64.tar.gz](https://github.com/nextbig-app/nilly-nano-tts/releases/download/v1.0.0/nilly-nano-linux-arm64.tar.gz) |
| `Darwin arm64` · Apple silicon | [nilly-nano-macos-arm64.tar.gz](https://github.com/nextbig-app/nilly-nano-tts/releases/download/v1.0.0/nilly-nano-macos-arm64.tar.gz) |
| iPhone with iOS 18 or later | [nilly-nano-ios-arm64.zip](https://github.com/nextbig-app/nilly-nano-tts/releases/download/v1.0.0/nilly-nano-ios-arm64.zip) |
| Apple Watch with watchOS 11 or later | [nilly-nano-watchos-arm64.zip](https://github.com/nextbig-app/nilly-nano-tts/releases/download/v1.0.0/nilly-nano-watchos-arm64.zip) |

[SHA-256 checksums](https://github.com/nextbig-app/nilly-nano-tts/releases/download/v1.0.0/SHA256SUMS) · Each package includes the same INT8 voice file.

### 2. Extract the archive

**Windows** · Right-click the ZIP file and select **Extract All**. Open PowerShell in the folder containing `runtime`. Run these commands on Intel or AMD x64. For other builds, replace `amd64` with `arm64` or `i686`.

```powershell
.\runtime\nilly-nano-windows-amd64.exe "Merhaba." -o hello.wav
Invoke-Item .\hello.wav
```

If `hello.wav` opens, installation is complete. In the examples below, replace `./nilly-nano` with the same EXE path. Use `curl.exe` for HTTP requests. Run the executable from PowerShell. The Windows binaries are unsigned.

**Linux and macOS**

Save the file to **Downloads**. Open Terminal in that folder. For example, on 64-bit Intel or AMD Linux, run the following commands in a folder without a previous extraction.

```bash
tar -xzf nilly-nano-linux-amd64.tar.gz
cd nilly-nano-linux-amd64
```

On Apple silicon, use these commands instead.

```bash
tar -xzf nilly-nano-macos-arm64.tar.gz
cd nilly-nano-macos-arm64
```

For ARM64 or 32-bit Linux, replace `amd64` in both Linux commands with `arm64` or `i686`. Keep `nilly-nano` and the `runtime/` folder together. No administrator access, compiler, or Python installation is required. If you cloned the repo, skip extraction and open the repository folder.

### 3. Check the installation

Run the first [WAV example](#generate-your-first-wav) below. You should see a new `greeting.wav` file in the current folder. If the launcher reports “Permission denied,” run `chmod +x nilly-nano runtime/nilly-nano-linux-amd64` with the executable name for your platform. On a 32-bit Linux system reporting `x86_64`, use `./runtime/nilly-nano-linux-i686` directly.

### Mobile setup

Unzip the matching archive on a Mac. **iPhone and Apple Watch** — Open `NillyDemo.xcodeproj` in Xcode, select your signing team, set a unique bundle ID, and run on a compatible ARM64 device. Tap **Speak**. Each project includes a precompiled static library for physical devices. Simulator builds are unsupported.

## Generate your first WAV

Use a new output path for each command. The runtime verifies the voice file before synthesis. For Python 3, try `python3 examples/synthesize.py "Merhaba." hello.wav`.

```sh
./nilly-nano "Bugün size nasıl yardımcı olabilirim?" -o greeting.wav
```

Open `greeting.wav` in an audio player. On macOS, run `afplay greeting.wav`. For a slower reading, try the same voice at 90% speed.

```sh
./nilly-nano --speed 0.9 "Toplantı yarın saat 14:30’da başlayacak." -o slower.wav
```

## Stream from localhost

Start the server once. It listens on the loopback interface and keeps the model loaded.

```sh
./nilly-nano --port 10086
```

In another terminal, send one complete sentence. For a playable file, request WAV. The server waits for the full utterance before returning it.

```sh
curl --fail --silent --show-error http://127.0.0.1:10086/v1/audio/speech \
  -H 'Content-Type: application/json' \
  -d '{"input":"Bu hafta tüm kitaplarda %25 indirim var.","response_format":"wav"}' \
  -o discount.wav
```

For a player that consumes raw PCM, omit `response_format`. The server streams each rendered segment in chunks of up to 960 samples. The first chunk contains up to 40 ms of audio. The example saves the bytes for inspection.

```sh
curl --fail --silent --show-error --no-buffer http://127.0.0.1:10086/v1/audio/speech \
  -H 'Content-Type: application/json' \
  -d '{"input":"Bugün size nasıl yardımcı olabilirim?"}' \
  -o greeting.pcm
```

| Request field | Accepted values |
| --- | --- |
| `input` | Required text, up to 20,000 characters. Send the full input in one request. |
| `response_format` | `pcm` (default, signed little-endian without a header) or `wav` |
| `speed` | 0.5 to 2.0, default 1.0 |
| `sample_rate` | 24000 only |

Reuse the connection for repeated requests. Supply a JSON body with a content length and keep it within 256 KiB. A missing final HTTP chunk means the stream is incomplete. Use a fresh filename for curl because it can overwrite an existing file.

### Troubleshooting

| Symptom | What to check |
| --- | --- |
| Model checksum mismatch | Use the executable and voice file from the same release. |
| CLI reports an existing file | Pick a new WAV path. |
| HTTP 422 | Check the sample rate, speed, and input. Try spelling out a mixed code. |
| A player cannot open the audio | Request WAV or configure the player for mono 24 kHz signed 16-bit little-endian PCM. |

## Five physical devices

The same 29 prompts produced **8 minutes and 17.8 seconds** of speech per device over 194 requests. The iPhone took 2.37 seconds of synthesis time. The watch took 13.95 seconds. Every output matched its counterpart in length across all five devices.

| Device | Runtime | Speed¹ | First audio p50 / p95¹ |
| --- | --- | ---: | ---: |
| MacBook Pro · M4 Max | Local HTTP | 257.70× | 7.13 / 13.55 ms |
| MacBook Air · M1 | Local HTTP | 182.71× | 9.78 / 19.19 ms |
| Raspberry Pi 4 · 4 GB | Local HTTP | 13.86× | 134.35 / 249.30 ms |
| iPhone 17 Pro | Native Rust | 209.67× | 8.40 / 17.32 ms |
| Apple Watch Ultra 2 | Native Rust | 35.69× | 50.04 / 101.48 ms |

¹ Combined results. Speed is seconds of audio generated per second of processing. First audio measures time to the first 960 samples, or 40 ms of PCM. The chart separates ordinary sentences from number-heavy prompts.

![General and numeral workloads by device, including speed, median, and p95 first audio](charts/device-performance.png)

**Test conditions.** One sequential run per device in December 2026. Each workload used five warm-ups, then 24 general sentences repeated six times or five numeral prompts repeated ten times. The Macs and Pi reused a loopback HTTP connection. Mobile apps called Rust directly, avoiding HTTP overhead. Timings exclude loading, connection setup, and playback. Compare devices within each runtime group first.

The M4 Max and M1 ran macOS 27.2.1 and 27.3 respectively. The Pi 4 Model B ran Debian 13 ARM64 and peaked at 11.57 MiB server RSS on general text. The iPhone ran iOS 27.3. The watch ran watchOS 27.3.

### CPU energy per minute of speech

![Nilly Nano CPU energy per minute of speech on general text was 1.25 J on M4 Max, 1.17 J on M1, 1.57 J on iPhone 17 Pro and 0.173 J on Apple Watch Ultra 2.](charts/energy-efficiency.png)

Compare models on the same device. For each model and device, we ran 136 sequential requests after warm-up and subtracted idle CPU energy from the energy attributed to the app. We generated audio without playing it. Bars show the median and whiskers span the full range across four runs of 24 general prompts and eight runs of five number-heavy prompts.

We tested only Nano on Apple Watch. These measurements exclude total device battery use and do not assess voice quality. [Method and measurement data](charts/energy-efficiency.json)

### How quickly does the watch speak?

On Apple Watch Ultra 2, the model loaded in **24.45 ms**. The first audio followed **28.94 ms** later. The watch generated all 6.188 seconds of the introduction itself. The iPhone collected the result after playback.

![One run of our native test app per device. First PCM including load took 26.75 ms on iPhone and 53.40 ms on Apple Watch.](charts/mobile-startup.png)

The test app rendered the whole introduction before calling the player. The playback command came at 166.78 ms on iPhone and 434.33 ms on the watch, measured from the start of the introduction task. Both players reported completion on their built-in speakers. These single observations exclude app launch. We did not measure acoustic onset, battery drain, or sustained thermal performance.

## Inside the voice file

| Property | Nilly Nano |
| --- | --- |
| Language and style | Turkish (tr) · one neutral voice |
| Parameters | 996,823 total · 889,749 reader · 107,074 vocoder |
| Storage | INT8 quantized weights with FP16 scales and additional FP16 weights |
| Inference | Rust · FP32 after loading |
| Voice file | `nilly-nano-int8.bin` · 1,051,880 bytes |
| Output | 24,000 Hz · mono · signed 16-bit PCM or WAV |

The Rust frontend expands written forms such as times and amounts, then converts the text to pronunciation and timing inputs. The reader predicts acoustic features. The vocoder turns them into waveform samples. **1.05 MB covers the voice file alone.** The executable contains the reading rules and needs additional memory at runtime.

## Where it fits

Use short, predictable Turkish prompts for an offline assistant, a local kiosk, or an embedded announcement. Test your own names, codes, and punctuation before deployment. Spell out ambiguous readings and handle rejected requests explicitly. Nano offers one neutral style without voice cloning or emotion controls.

The mobile measurements come from a native test app. They do not imply an installable app or SDK. We have no device measurements for iPad, Android, or Raspberry Pi 5.

## How well does it read Turkish?

On **150 call-center sentences**, the recognizer transcribed 139 without a word error when scoring allowed equivalent forms of numbers, currencies, spacing, and suffixes. The stricter comparison shows how much those choices matter.

| Scoring rule | Word error rate | Character error rate | Zero word errors |
| --- | ---: | ---: | ---: |
| Accepted variants | 0.964% | 0.216% | 139 / 150 |
| Strict | 5.01% | 2.37% | 128 / 150 |

![Word and character error rates with accepted variants on 150 matched sentences](charts/reading-errors.png)

These prompts helped shape the reader. Treat the scores as development measurements. We transcribed Nano with faster-whisper large-v3 in Turkish, FP32, beam size 5. Recognition errors affect both rates. The comparison systems use archived results with different voices and inference settings. The figures do not measure listener preference.

### What survives a phone call?

We passed the first 500 critical prompts by ID from TR-TTS-Bench through a 300–3400 Hz telephone filter and G.711 A-law encoding. A sentence passed only when every annotated detail matched. Nano rendered 490 inputs. **420 of 500 passed**, including 207 of 233 amounts and 144 of 156 dates. Ten rejected inputs counted as failures.

![All-details-correct rates on telephone audio. Nilly Nano passed 420 of 500 prompts.](charts/call-details.png)

Phone numbers passed in 65 of 86 cases. **Only 4 of 25 IBANs passed.** Use a separate verification step for identifiers. On the broader 5,000-input set, Nano produced audio for 3,832 inputs (76.64%). That figure measures coverage only. It says nothing about the accuracy of those readings.

## Meet Nilly Mini

**This film features Nilly Mini**, a separate Turkish speech model developed by NextBigApp for call centers. The three WAV samples above and the device benchmarks on this page feature Nilly Nano.

https://github.com/user-attachments/assets/a1132f1d-849c-4d2b-81b5-5b18d3001adb

**Nilly Mini · A Day in the Call Center** · Turkish · 1 min 41 sec

[Watch on YouTube](https://youtu.be/msisIXIChHY) · [Hear Nilly Mini and compare models](https://nextbig.app/apps/tap-grow/turkish-voice-model) · [Open the MP4](https://nextbig.app/nilly-mini/nilly-mini.mp4)

## License

The **[Nilly Nano Community License 1.0](https://github.com/nextbig-app/nilly-nano-tts/blob/v1.0.0/LICENSE)** covers the weights and runtime. Personal, academic, and commercial use is free. You can self-host, use generated audio commercially, and ship Nilly Nano inside your application or device.

- Credit **Nilly Nano by NextBigApp** in your product, service, publication, or publicly shared work. An About screen, documentation, or accompanying description is enough. Individual recordings need no spoken credit.
- Include the license with embedded distributions. Standalone redistribution, resale, and rebranding of the model or runtime are prohibited.
- Selling access to a standalone text-to-speech API requires a [separate license from NextBigApp](https://nextbig.app/contact).

[Example code is MIT-licensed](https://github.com/nextbig-app/nilly-nano-tts/blob/v1.0.0/examples/LICENSE). Third-party components retain their own licenses.
