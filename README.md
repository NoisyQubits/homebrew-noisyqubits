# homebrew-noisyqubits

Homebrew tap for [NoisyQubits](https://github.com/NoisyQubits) tools.

## Usage

```sh
brew tap noisyqubits/noisyqubits
brew trust noisyqubits/noisyqubits   # required once: recent Homebrew won't load
                                     # a formula from an untrusted third-party tap
```

## Formulae

### recall

History-backed predictive command suggestions for Zsh —
[source](https://github.com/NoisyQubits/recall).

```sh
brew install recall
echo 'source "$(brew --prefix recall)/libexec/recall.plugin.zsh"' >> ~/.zshrc
```

Suggestions from your history appear as you type. Down selects one, Right accepts
it, and Enter runs exactly what is on the command line. Up keeps walking through
your history as usual.

### tripletap

Three-finger-click Play/Pause for the macOS trackpad —
[source](https://github.com/NoisyQubits/TripleTap).

```sh
brew install tripletap
brew services start tripletap    # run in background, start at login
```

Add `--HEAD` to build the latest `main` instead of the tagged release.

## Casks

### filespoke

Local macOS file conversion and editing from a Finder Shift-drag wheel —
[source](https://github.com/NoisyQubits/FileSpoke). It handles images, video,
audio, PDF, text/subtitles, and archives, saving new files beside the originals.

```sh
brew install --cask filespoke
open -a FileSpoke
```

Apple Silicon, macOS 14+. Grant Accessibility permission for the Finder drag
gesture; the menu bar file picker works without it. The app is ad hoc signed and
not notarized, so macOS may require opening it once from Finder.

### keep-warm

Menu bar app that keeps a MacBook's palm rest at a chosen temperature, with
battery and chip temperature limits —
[source](https://github.com/NoisyQubits/keep-my-mac-warm).

```sh
brew install --cask keep-warm
open -a "Keep Warm"
```

Apple Silicon, macOS 15+. Tested on a MacBook Air M5. The app is ad hoc signed
and not notarized, so macOS may ask you to allow it in System Settings > Privacy
& Security.

### speechflow

On-device macOS dictation — double-tap Right Shift, speak, and it types the
transcription into the focused app. Fully offline (sherpa-onnx + Moonshine) —
[source](https://github.com/NoisyQubits/SpeechFlow).

```sh
brew install --cask speechflow
open -a SpeechFlow
```

Apple Silicon, macOS 13+. First launch downloads the speech model (~370 MB)
once; then grant Microphone + Accessibility. The app is self-signed (not
notarized) — if macOS blocks it, right-click → Open, or add `--no-quarantine`.

### tidylater

Menu bar app that renames and files your downloads after a while, using rules
you set and Apple's on-device model
([source](https://github.com/NoisyQubits/TidyLater)).

```sh
brew install --cask tidylater
open -a TidyLater
```

Apple Silicon, macOS 26+, with Apple Intelligence turned on. The app is ad hoc
signed and not notarized, so macOS may ask you to allow it in System Settings >
Privacy & Security.
